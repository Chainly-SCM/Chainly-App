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
    if (widget.reportId != null) {
      context.read<ReportsCubit>().getReportById(widget.reportId!);
    } else {
      debugPrint('⚠️ No reportId provided to OneInsightsScreen');
    }
  }

  double _safeRate(double value) {
    if (value.isNaN || value.isInfinite) return 0.0;
    return value.clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<ReportsCubit, ReportsState>(
          builder: (context, state) {
            if (state is ReportsInitial || state is GetReportByIdLoading) {
              return centeredCupertinoLoader();
            }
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

  Widget _buildBody(GetReportByIdSuccess state) {
    final report = state.report;
    final defectRate = _safeRate(report.defectiveRatio / 100);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BackScreenHeader(
            context,
            text: "Insights",
            iconPath: AppImages.filter,
            ontap: () {},
          ),
          const SizedBox(height: 24),
          InsightsSummaryCard(
            defectedCount: report.defectiveProducts,
            flawlessCount: report.goodProducts,
            defectPercent: defectRate,
          ),
          const SizedBox(height: 16),
          InsightsInfoCard(
            videoName: report.videoName.isNotEmpty
                ? report.videoName
                : 'Video ${report.reportId}',
            productionLine: report.productionLineName,
            dateTime: formatDateForDisplay(report.startedAt),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
