import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Insights/data/models/report_summary_model.dart';
import 'package:chainly/feature/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/feature/Insights/presentation/screens/insights_filter_screen.dart';
import 'package:chainly/feature/Insights/presentation/widgets/defected_products_card.dart';
import 'package:chainly/feature/Insights/presentation/widgets/error_state.dart';
import 'package:chainly/feature/Insights/presentation/widgets/production_line_selector.dart';
import 'package:chainly/feature/Insights/presentation/widgets/progress_indicators.dart';
import 'package:chainly/feature/Detection/data/models/product_lines/product_line_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InsightsScreen extends StatefulWidget {
  final int? productionLineId;

  const InsightsScreen({super.key, this.productionLineId});

  @override
  State<InsightsScreen> createState() => _InsightsScreenState();
}

class _InsightsScreenState extends State<InsightsScreen> {
  DateTime? _startDate;
  DateTime? _endDate;
  String _startDateApi = '';
  String _endDateApi = '';
  ProductLine? _selectedProductLine;

  @override
  void initState() {
    super.initState();
    _initializeDates();
    _loadProductionLines();
  }

  void _initializeDates() {
    final now = DateTime.now();
    _endDate = now;
    _startDate = now.subtract(const Duration(days: 7));
    _startDateApi = _formatDateForApi(_startDate!);
    _endDateApi = _formatDateForApi(_endDate!);
  }

  String _formatDateForApi(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T00:00:00.000Z";
  }

  void _loadProductionLines() {
    context.read<ProductionLinesCubit>().fetchProductionLines();
  }

  void _loadReportSummary() {
    final productionLineId =
        _selectedProductLine?.id ?? widget.productionLineId;

    if (productionLineId != null) {
      context.read<ReportSummaryCubit>().fetchReportSummary(
        productionLineId: productionLineId,
        startDate: _startDateApi,
        endDate: _endDateApi,
      );
    }
  }

  void _onProductLineSelected(ProductLine? productLine) {
    setState(() {
      _selectedProductLine = productLine;
    });
    _loadReportSummary();
  }

  Future<void> _openFilterScreen() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InsightsFilterScreen(
          initialStartDate: _startDate,
          initialEndDate: _endDate,
        ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _startDateApi = result['startDate'];
        _endDateApi = result['endDate'];
        _startDate = result['startDateDisplay'];
        _endDate = result['endDateDisplay'];
      });
      _loadReportSummary();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProductionLinesCubit, ProductionLinesState>(
          listener: (context, state) {
            if (state is ProductionLinesLoaded) {
              // Auto-select the first product line or the one from widget
              if (state.productLines.isNotEmpty) {
                final initialLine = widget.productionLineId != null
                    ? state.productLines.firstWhere(
                        (line) => line.id == widget.productionLineId,
                        orElse: () => state.productLines.first,
                      )
                    : state.productLines.first;

                setState(() {
                  _selectedProductLine = initialLine;
                });
                _loadReportSummary();
              }
            }
          },
        ),
      ],
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Insights'),
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: _openFilterScreen,
            ),
          ],
        ),
        body: BlocBuilder<ReportSummaryCubit, ReportSummaryState>(
          builder: (context, state) {
            if (state is ReportSummaryLoading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            } else if (state is ReportSummaryError) {
              return ErrorState(
                message: state.message,
                onRetry: _loadReportSummary,
              );
            } else if (state is ReportSummaryLoaded) {
              return _buildContent(state.summary);
            } else {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              );
            }
          },
        ),
      ),
    );
  }

  Widget _buildContent(ReportSummaryModel summary) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),

          ProgressIndicators(summary: summary),
          const SizedBox(height: 30),

          BlocBuilder<ProductionLinesCubit, ProductionLinesState>(
            builder: (context, state) {
              if (state is ProductionLinesLoading) {
                return const CircularProgressIndicator(
                  color: AppColors.primary,
                );
              } else if (state is ProductionLinesError) {
                return Text('Error: ${state.message}');
              } else if (state is ProductionLinesLoaded) {
                return ProductionLineSelector(
                  productLines: state.productLines,
                  selectedProductLine: _selectedProductLine,
                  onProductLineSelected: _onProductLineSelected,
                );
              }
              return const SizedBox();
            },
          ),
          const SizedBox(height: 20),

          DefectedProductsCard(summary: summary),
        ],
      ),
    );
  }
}
