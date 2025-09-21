import 'package:chainly/feature/Detection/presentation/widgets/defected_products_card.dart';
import 'package:chainly/feature/Detection/presentation/widgets/insights_circles.dart';
import 'package:chainly/feature/Detection/presentation/widgets/insights_header.dart';
import 'package:chainly/feature/Detection/presentation/widgets/pagination_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';

class OneInsightsScreen extends StatefulWidget {
  final int? reportId;
  const OneInsightsScreen({super.key, this.reportId});

  @override
  State<OneInsightsScreen> createState() => _OneInsightsScreenState();
}

class _OneInsightsScreenState extends State<OneInsightsScreen> {
  int currentPage = 1;
  final int itemsPerPage = 3;

  @override
  void initState() {
    super.initState();
    if (widget.reportId != null) {
      Future.microtask(() {
        context.read<ReportsCubit>().getReportById(widget.reportId!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              if (state is GetReportByIdLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is GetReportByIdSuccess) {
                final report = state.report;
                final defectRate = report.defectRate;
                final successRate = 1 - defectRate;

                final totalProducts = 100;
                final defectedProducts = (defectRate * totalProducts).round();

                final items = [
                  {"id": "Session ${report.sessionId}", "date": report.date},
                ];

                int totalPages = (items.length / itemsPerPage).ceil();
                int startIndex = (currentPage - 1) * itemsPerPage;
                int endIndex = (startIndex + itemsPerPage).clamp(0, items.length);
                final currentItems = items.sublist(startIndex, endIndex);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InsightsHeader(date: report.date),
                    const SizedBox(height: 20),
                    InsightsCircles(
                      successRate: successRate,
                      defectRate: defectRate,
                    ),
                    const SizedBox(height: 30),
                    DefectedProductsCard(
                      defectedProducts: defectedProducts,
                      totalProducts: totalProducts,
                      productionLine: (report.productionLine as String?) ?? "Production Line",
                      isDefected: report.isDefected,
                      items: currentItems,
                    ),
                    const SizedBox(height: 16),
                    PaginationBar(
                      totalPages: totalPages,
                      currentPage: currentPage,
                      onPageChanged: (page) {
                        setState(() => currentPage = page);
                      },
                    ),
                  ],
                );
              } else if (state is ReportsError) {
                return Center(
                  child: Text('Error: ${state.message}'),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
