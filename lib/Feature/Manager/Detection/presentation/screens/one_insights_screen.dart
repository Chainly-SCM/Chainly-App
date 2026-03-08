import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/format_date.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Shared/utils/insights_summary_card.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/insights_info_card.dart';

// ─── Toggle this to true when the API is down and you want to preview the UI ──
const bool _kUseDummyData = true;

class OneInsightsScreen extends StatefulWidget {
  final int? reportId;
  const OneInsightsScreen({super.key, this.reportId});

  @override
  State<OneInsightsScreen> createState() => _OneInsightsScreenState();
}

class _OneInsightsScreenState extends State<OneInsightsScreen> {
  @override
  void initState() {
    super.initState();
    if (!_kUseDummyData) {
      Future.microtask(() {
        if (mounted)
          context.read<ReportsCubit>().getReportById(widget.reportId!);
      });
    }
  }

  double _safeRate(double value) {
    if (value.isNaN || value.isInfinite) return 0.0;
    return value.clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    if (_kUseDummyData) return _buildDummyScreen();

    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ReportsCubit, ReportsState>(
          builder: (context, state) {
            if (state is GetReportByIdLoading) return centeredCupertinoLoader();
            if (state is ReportsError) {
              return AppErrorWidget.fromError(
                error: state.message,
                onRetry: () => context.read<ReportsCubit>().getReportById(
                  widget.reportId!,
                ),
              );
            }
            if (state is GetReportByIdSuccess) return _buildBody(state);
            return AppErrorWidget.notFound(message: 'No report data available');
          },
        ),
      ),
    );
  }

  // ── Dummy preview ────────────────────────────────────────────────────────────
  Widget _buildDummyScreen() {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BackScreenHeader(
                context,
                text: "Insights",
                iconPath: AppImages.filter,
                ontap: () {},
              ),
              verticalSpace(20),
              const InsightsSummaryCard(
                defectedCount: 100,
                flawlessCount: 300,
                defectPercent: 0.75,
              ),
              verticalSpace(16),
              const InsightsInfoCard(
                videoName: 'Video Name 1009',
                productionLine: 'Production Line 01',
                dateTime: '10:43, 12 Feb',
              ),
              verticalSpace(16),
            ],
          ),
        ),
      ),
    );
  }

  // ── Real data ────────────────────────────────────────────────────────────────
  Widget _buildBody(GetReportByIdSuccess state) {
    final report = state.report;
    final total = report.totalProducts;
    final defectRate = _safeRate(
      total > 0 ? report.defectiveCount / total : 0.0,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          InsightsSummaryCard(
            defectedCount: report.defectiveCount,
            flawlessCount: report.nonDefectiveCount,
            defectPercent: defectRate,
          ),
          const SizedBox(height: 16),
          InsightsInfoCard(
            videoName: 'Video Name ${report.reportId}',
            productionLine: report.productionLine.lineName,
            dateTime: formatDateForDisplay(report.reportDate),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
