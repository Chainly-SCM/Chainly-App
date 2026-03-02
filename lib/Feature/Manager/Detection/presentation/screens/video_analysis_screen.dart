import 'dart:io';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/analysis_progress.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoAnalysisScreen extends StatelessWidget {
  final int productionLineId;
  final ReportsRepository reportsRepository;
  const VideoAnalysisScreen({
    super.key,
    required this.productionLineId,
    required this.reportsRepository,
  });

  Future<void> _pickAndUploadVideo(BuildContext context) async {
    final result = await FilePicker.platform.pickFiles(type: FileType.video);
    if (result != null) {
      final file = File(result.files.single.path!);
      context.read<VideoAnalysisCubit>().analyzeVideo(file);
    }
  }

  Future<void> _storeSessionIdAndNavigate(
    BuildContext context,
    VideoAnalysisCompleted state,
  ) async {
    try {
      // Store session ID and get the report data
      final storeResponse = await reportsRepository.storeSessionId(
        state.sessionId,
        productionLineId,
      );
      print('🎯 Store session response: ${storeResponse.reportId}');

      // Navigate to analysis complete screen with report data
      if (context.mounted) {
        Navigator.pushNamed(
          context,
          Routes.analysisComplete,
          arguments: {
            'reportId': storeResponse.reportId,
            'state': state, // Pass the VideoAnalysisCompleted state
          },
        );
      }
    } catch (e) {
      // Show error dialog if storing session ID fails
      if (context.mounted) {
        showCustomDialog(
          context,
          title: "Error",
          message: "Failed to store session data: ${e.toString()}",
          isSuccess: false,
          onPressed: () {
            Navigator.of(context).pop();
          },
        );
      }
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
              BackScreenHeader(context, text: "Video Analysis"),
              verticalSpace(20),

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
                          CustomButton(
                            text: "Upload a video",
                            onPressed: () => _pickAndUploadVideo(context),
                          ),
                        ],
                      );
                    } else if (state is VideoAnalysisUploading) {
                      return Center(
                        child: Column(
                          children: [
                            verticalSpace(320),
                            centeredCupertinoLoader(),

                            verticalSpace(10),
                            Text(
                              "Uploading video...",
                              style: AppTextStyles.urbanist16SemiBold(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      );
                    } else if (state is VideoAnalysisProcessing) {
                      return AnalysisProgress(
                        progress: state.status.progress,
                        stage: state.status.currentStage,
                      );
                    } else if (state is VideoAnalysisCompleted) {
                      // Store session ID and then navigate
                      _storeSessionIdAndNavigate(context, state);
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            centeredCupertinoLoader(),
                            verticalSpace(10),
                            Text(
                              "Preparing your video....",
                              style: AppTextStyles.urbanist16SemiBold(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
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
