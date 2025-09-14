import 'dart:io';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/analysis/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/analysis/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/analysis/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/analysis/data/repos/reports_repo.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';
import 'package:chainly/feature/analysis/presentation/widgets/video_player.dart';
import 'package:chainly/feature/analysis/presentation/screens/insights_screen.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AnalysisScreen extends StatelessWidget {
   final int productionLineId;
  const AnalysisScreen({super.key, required this.productionLineId});

  Future<void> _pickAndUploadVideo(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null) {
      final file = File(result.files.single.path!);
      context.read<VideoAnalysisCubit>().analyzeVideo(file);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Video Analysis")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Upload Button
              ElevatedButton.icon(
                icon: const Icon(Icons.upload_file,color: AppColors.primary),
                label: const Text(
                  "Upload Video",
                  style: TextStyle(color: AppColors.primary),
                ),
                onPressed: () => _pickAndUploadVideo(context),
              ),
              const SizedBox(height: 16),

              // BlocBuilder to handle states
              Expanded(
                child: BlocBuilder<VideoAnalysisCubit, VideoAnalysisState>(
                  builder: (context, state) {
                    if (state is VideoAnalysisInitial) {
                      return const Center(
                        child: Text("Upload a video to start analysis."),
                      );
                    } else if (state is VideoAnalysisUploading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is VideoAnalysisProcessing) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CircularProgressIndicator(color:AppColors.primary),
                            const SizedBox(height: 16),
                            Text("Stage: ${state.status.currentStage}"),
                            Text(
                              "Progress: ${(state.status.progress).toStringAsFixed(0)}%",
                            ),
                          ],
                        ),
                      );
                    } else if (state is VideoAnalysisCompleted) {
                      return Column(
                        children: [
                          Flexible(
                            child: Center(
                              child: VideoPlayerWidget(
                                videoUrl: state.localVideoPath,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            icon: const Icon(Icons.insights,color: AppColors.primary),
                            label: const Text(
                              "View Insights",
                              style: TextStyle(color: AppColors.primary),
                            ),
                            onPressed: () {
                              final apiService = ApiService(Dio());
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BlocProvider(
                                    create: (context) => ReportsCubit(
                                      ReportsRepository(apiService),
                                    ),
                                    child: const InsightsScreen(reportId: 6),
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 12),
                        ],
                      );
                    } else if (state is VideoAnalysisError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                           
                            Text(
                              state.message,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () {
                                context.read<VideoAnalysisCubit>().reset();
                              },
                              child: const Text("Try Again"),
                            ),
                          ],
                        ),
                      );
                    }
                    return const SizedBox.shrink();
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
