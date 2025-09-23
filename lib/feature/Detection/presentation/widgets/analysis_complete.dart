import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/Detection/presentation/widgets/video_player.dart';
import 'package:chainly/feature/orders/presentation/widgets/custom_buttons.dart';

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
                width: double.infinity,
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
                child: CustomButton(
                  text: "View Insights",
                  onPressed: () {
                    debugPrint(
                      '🎯 View Insights clicked with sessionId: ${state?.sessionId ?? 'null'}',
                    );
                    debugPrint('🎯 Report ID: ${reportId}');
                    debugPrint(
                      '🎯 State type: ${state?.runtimeType ?? 'null'}',
                    );

                    debugPrint('🎯 Navigating with reportId: ${reportId}');
                    Navigator.pushNamed(
                      context,
                      Routes.oneInsightDetails,
                      arguments: reportId,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
