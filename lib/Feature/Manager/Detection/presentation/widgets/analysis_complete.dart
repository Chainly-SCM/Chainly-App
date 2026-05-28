import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/utils/screen_header.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/video_player.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/custom_buttons.dart';

class AnalysisComplete extends StatelessWidget {
  final dynamic state;
  final int reportId;
  const AnalysisComplete({
    super.key,
    required this.state,
    required this.reportId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
                width: 600,
                height: 300,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: state?.localVideoPath != null
                      ? VideoPlayerWidget(videoUrl: state.localVideoPath)
                      : const Center(
                          child: Text(
                            'Video not available',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    CustomButton(
                      text: "View Insights",
                      onPressed: () {
                        debugPrint(
                          '🎯 View Insights clicked with sessionId: ${state?.sessionId ?? 'null'}',
                        );
                        debugPrint('🎯 Report ID: $reportId');
                        debugPrint(
                          '🎯 State type: ${state?.runtimeType ?? 'null'}',
                        );

                        debugPrint('🎯 Navigating with reportId: $reportId');
                        Navigator.pushNamed(
                          context,
                          Routes.oneInsightDetails,
                          arguments: reportId,
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {
                        // Navigate back to DetectionScreen and remove all previous routes
                        // Pass a flag to indicate we should refresh
                        Navigator.pushNamedAndRemoveUntil(
                          context,
                          Routes.detection,
                          (route) => false,
                          arguments: {'shouldRefresh': true},
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        side: const BorderSide(color: AppColors.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Back to Home",
                        style: AppTextStyles.urbanist18Medium(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
