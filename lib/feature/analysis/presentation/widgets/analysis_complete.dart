import 'package:chainly/feature/analysis/presentation/widgets/video_player.dart';
import 'package:chainly/feature/orders/presentation/widgets/custom_buttons.dart';
import 'package:flutter/material.dart';

class AnalysisComplete extends StatelessWidget {
  final dynamic state;
  const AnalysisComplete({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Flexible(
                            child: Center(
                              child: VideoPlayerWidget(
                                videoUrl: state.localVideoPath,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          CustomButton(
                            text: "View Insights",
                            onPressed: () {
                              // final apiService = ApiService(Dio());
                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //     builder: (context) => BlocProvider(
                              //       create: (context) => ReportsCubit(
                              //         ReportsRepository(apiService),
                              //       ),
                              //       child: const InsightsScreen(reportId: 6),
                              //     ),
                              //   ),
                              // );
                            },
                          ),

                          const SizedBox(height: 12),
                        ],
                      )
    );
  }
}