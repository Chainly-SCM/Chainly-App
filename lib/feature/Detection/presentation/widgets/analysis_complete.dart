import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/presentation/widgets/video_player.dart';
import 'package:chainly/feature/orders/presentation/widgets/custom_buttons.dart';

class AnalysisComplete extends StatelessWidget {
  final dynamic state;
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
        child: BlocListener<ReportsCubit, ReportsState>(
          listener: (context, reportState) {
            if (reportState is StoreSessionSuccess) {
              // Use the report ID from the storeSessionId response
              if (reportState.response.report != null) {
                final reportId = reportState.response.report!.id;
                print('🎯 Got report ID from session store: $reportId');

                Navigator.pushNamed(
                  context,
                  Routes.oneInsightDetails,
                  arguments: reportId, // Pass reportId as int
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Report data not available in response'),
                  ),
                );
              }
            } else if (reportState is ReportsError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${reportState.message}')),
              );
            }
          },
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Align(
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
                      borderRadius: BorderRadius.circular(
                        10,
                      ), // Slightly smaller to account for border
                      child: SizedBox(
                        width: double.infinity,
                        height: double.infinity,
                        child: VideoPlayerWidget(
                          videoUrl: state.localVideoPath,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: CustomButton(
                      text: "View Insights",
                      onPressed: () {
                        print(
                          '🎯 View Insights clicked with sessionId: ${state.sessionId}',
                        );
                        print('🎯 ProductionLineId: $productionLineId');

                        // Store session ID to get the report with ID
                        if (productionLineId != null) {
                          context.read<ReportsCubit>().storeSessionId(
                            state.sessionId,
                            productionLineId!,
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Production line ID is required'),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}