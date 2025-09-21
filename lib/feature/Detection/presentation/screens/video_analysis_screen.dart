import 'dart:io';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_complete.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_progress.dart';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoAnalysisScreen extends StatelessWidget {
  final int productionLineId;
  const VideoAnalysisScreen({super.key, required this.productionLineId});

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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              CustomButton(
                text: "Upload a video",
                onPressed: () => _pickAndUploadVideo(context),
              ),
              const SizedBox(height: 16),

              // BlocBuilder to handle states
              Expanded(
                child: BlocConsumer<VideoAnalysisCubit, VideoAnalysisState>(
                  listener: (context, state) {
                    if (state is VideoAnalysisError) {
                      showCustomDialog(
                        context,
                        title: "Error",
                        message: state.message,
                        isSuccess: false,
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                      );
                    }
                    if (state is VideoAnalysisCompleted) {
                      // Handle completion in listener
                      context
                          .read<ReportsCubit>()
                          .storeSessionId(state.sessionId, productionLineId)
                          .then((_) {
                            if (context.mounted) {
                              Navigator.pushReplacementNamed(
                                context,
                                Routes.AnalysisComplete,
                                arguments: {
                                  'state': state,
                                  'productionLineId': productionLineId,
                                },
                              );
                            }
                          })
                          .catchError((error) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Failed to store session: $error',
                                ),
                                backgroundColor: Colors.red,
                              ),
                            );
                          });
                    }
                  },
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
