import 'dart:io';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/analysis/data/repos/reports_repo.dart';
import 'package:chainly/feature/analysis/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/analysis/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/analysis/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/analysis/presentation/widgets/analysis_complete.dart';
import 'package:chainly/feature/analysis/presentation/widgets/analysis_progress.dart';

import 'package:dio/dio.dart';
import 'package:chainly/feature/analysis/presentation/widgets/video_player.dart';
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
              CustomButton(
                text: "Upload a video",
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
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    } else if (state is VideoAnalysisProcessing) {
                      return AnalysisProgress(
                        progress: state.status.progress,
                        stage: state.status.currentStage,
                      );
                    } else if (state is VideoAnalysisCompleted) {
                      return  AnalysisComplete(state: state);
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
