import 'dart:io';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_complete.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_progress.dart';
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
              verticalSpace(3),
              BackScreenHeader(text: "Video Analysis"),
              verticalSpace(20),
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
                  },
                  builder: (context, state) {
                    if (state is VideoAnalysisInitial) {
                      return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Image.asset(AppImages.upload),
                          ),

                          const Center(
                            child: Text("Upload a video to start analysis."),
                          ),
                        ],
                      );
                    } else if (state is VideoAnalysisUploading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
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
                      Navigator.pushNamed(
                        context,
                        Routes.analysisComplete,
                        arguments: {
                          'state': state,
                          'productionLineId': productionLineId,
                        },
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
