import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/feature/Detection/presentation/widgets/video_player.dart';
import 'package:chainly/feature/orders/presentation/widgets/custom_buttons.dart';

class AnalysisComplete extends StatelessWidget {
  final dynamic state; // يحتوى على sessionId و localVideoPath
  final int? productionLineId;
  final Report? report; // Report data from storeSessionId response

  const AnalysisComplete({
    super.key,
    required this.state,
    this.productionLineId,
    this.report,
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
                  child: VideoPlayerWidget(videoUrl: state.localVideoPath),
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
                    debugPrint('🎯 Report: $report');

                    if (report != null) {
                      // Navigate directly with the report ID since we already have the report data
                      Navigator.pushNamed(
                        context,
                        Routes.oneInsightDetails,
                        arguments: report!.id,
                      );
                    } else {
                      showCustomDialog(
                        context,
                        title: "Error",
                        message:
                            "Report data is not available. Please try again.",
                        isSuccess: false,
                        onPressed: () => Navigator.of(context).pop(),
                      );
                    }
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
