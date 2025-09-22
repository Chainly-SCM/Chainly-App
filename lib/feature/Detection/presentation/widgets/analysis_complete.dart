import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/presentation/widgets/video_player.dart';
import 'package:chainly/feature/orders/presentation/widgets/custom_buttons.dart';

class AnalysisComplete extends StatelessWidget {
  final dynamic state; // يحتوى على sessionId و localVideoPath
  final int? productionLineId;

  const AnalysisComplete({
    super.key,
    required this.state,
    this.productionLineId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => ReportsCubit(getIt<ReportsRepository>()),
        child: BlocConsumer<ReportsCubit, ReportsState>(
          listener: (context, reportState) {
            // لو العملية نجحت و رجع تقرير
            if (reportState is StoreSessionSuccess) {
              final report = reportState.response.report;
              if (report != null) {
                final reportId = report.id;
                debugPrint('🎯 Got report ID: $reportId');
                Navigator.pushNamed(
                  context,
                  Routes.oneInsightDetails,
                  arguments: reportId,
                );
              } else {
                showCustomDialog(
                  context,
                  title: "Error",
                  message: "Report data not available in response",
                  isSuccess: false,
                  onPressed: () {
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pop();
                    context.read<ReportsCubit>().resetState();
                  },
                );
              }
            }
            else if (reportState is ReportsError) {
              showCustomDialog(
                context,
                title: "Error",
                message: reportState.message,
                isSuccess: false,
                onPressed: () {
                  Navigator.of(
                    context,
                    rootNavigator: true,
                  ).pop();
                  context.read<ReportsCubit>().resetState();
                },
              );
            }
          },
          builder: (context, reportState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    const Align(
                      alignment: Alignment.center,
                      child: ScreenHeader(text: "Analysis Results"),
                    ),
                    const SizedBox(height: 40),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primary, width: 2),
                        color: AppColors.white,
                      ),
                      width: double.infinity,
                      height: 300,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: VideoPlayerWidget(
                          videoUrl: state.localVideoPath,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: CustomButton(
                        text: "View Insights",
                        onPressed: () {
                          debugPrint(
                            '🎯 View Insights clicked with sessionId: ${state.sessionId}',
                          );
                          debugPrint('🎯 ProductionLineId: $productionLineId');

                          if (productionLineId != null) {
                            // استدعاء تخزين sessionId للحصول على التقرير
                            context.read<ReportsCubit>().storeSessionId(
                              state.sessionId,
                              productionLineId!,
                            );
                          } else {
                            showCustomDialog(
                              context,
                              title: "Error",
                              message:
                                  "Production Line ID is missing. Cannot fetch report.",
                              isSuccess: false,
                              onPressed: () => Navigator.of(context).pop(),
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (reportState is GetReportByIdLoading)
                      const CircularProgressIndicator(color: AppColors.primary),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
