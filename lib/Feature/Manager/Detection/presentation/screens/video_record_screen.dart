import 'dart:io';
import 'package:camera/camera.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/analysis_progress.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VideoRecorderScreen extends StatefulWidget {
  final CameraDescription camera;
  final int productionLineId;
  final ReportsRepository reportsRepository;
  const VideoRecorderScreen({
    super.key,
    required this.camera,
    required this.productionLineId,
    required this.reportsRepository,
  });

  @override
  State<VideoRecorderScreen> createState() => _VideoRecorderScreenState();
}

class _VideoRecorderScreenState extends State<VideoRecorderScreen> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  bool _isRecording = false;
  File? _recordedFile;

  @override
  void initState() {
    super.initState();
    _controller = CameraController(widget.camera, ResolutionPreset.medium);
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _startOrStopRecording() async {
    if (_isRecording) {
      final file = await _controller.stopVideoRecording();
      setState(() {
        _isRecording = false;
        _recordedFile = File(file.path);
      });

      if (_recordedFile != null) {
        context.read<VideoAnalysisCubit>().analyzeVideo(_recordedFile!);
      }
    } else {
      await _initializeControllerFuture;
      await _controller.startVideoRecording();
      setState(() => _isRecording = true);
    }
  }

  Future<void> _storeSessionIdAndNavigate(
    BuildContext context,
    VideoAnalysisCompleted state,
  ) async {
    try {
      // Store session ID and get the report data
      final storeResponse = await widget.reportsRepository.storeSessionId(
        state.sessionId,
        widget.productionLineId,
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
    return BlocConsumer<VideoAnalysisCubit, VideoAnalysisState>(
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
        if (state is VideoAnalysisUploading) {
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  verticalSpace(350),

                  centeredCupertinoLoader(color: AppColors.primary),
                  verticalSpace(10),
                  Text(
                    "Uploading video...",
                    style: AppTextStyles.urbanist16SemiBold(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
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
            child: centeredCupertinoLoader(color: AppColors.primary),
          );
        }
        return Scaffold(
          backgroundColor: Colors.black,
          body: FutureBuilder<void>(
            future: _initializeControllerFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.done) {
                return Stack(
                  children: [
                    Positioned.fill(child: CameraPreview(_controller)),

                    Positioned(
                      top: 40,
                      left: 16,
                      child: CircleAvatar(
                        backgroundColor: Colors.white70,
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),

                    Center(
                      child: Container(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 80,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white70, width: 2),
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 40,
                      left: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap:
                            (state is VideoAnalysisUploading ||
                                state is VideoAnalysisProcessing)
                            ? null
                            : _startOrStopRecording,
                        child: Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 4),
                            color:
                                (state is VideoAnalysisUploading ||
                                    state is VideoAnalysisProcessing)
                                ? Colors.grey
                                : (_isRecording
                                      ? Colors.redAccent
                                      : Colors.white),
                          ),
                          child:
                              (state is VideoAnalysisUploading ||
                                  state is VideoAnalysisProcessing)
                              ? Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: centeredCupertinoLoader(
                                    color: AppColors.primary,
                                  ),
                                )
                              : Icon(
                                  _isRecording
                                      ? Icons.stop
                                      : Icons.fiber_manual_record,
                                  color: Colors.black,
                                  size: 28,
                                ),
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return Center(
                  child: centeredCupertinoLoader(color: AppColors.primary),
                );
              }
            },
          ),
        );
      },
    );
  }
}
