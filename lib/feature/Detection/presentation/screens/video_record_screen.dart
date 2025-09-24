import 'dart:io';
import 'package:camera/camera.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_state.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_progress.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;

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

      // Create a proper MP4 file path
      final directory = await getApplicationDocumentsDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final mp4FilePath = path.join(directory.path, 'video_$timestamp.mp4');

      // Copy the recorded file to MP4 format
      final mp4File = File(mp4FilePath);
      await File(file.path).copy(mp4FilePath);

      // Clean up the temporary file
      await File(file.path).delete();

      setState(() {
        _isRecording = false;
        _recordedFile = mp4File;
      });

      if (_recordedFile != null) {
        print('🎬 Recorded video saved as: ${_recordedFile!.path}');
        context.read<VideoAnalysisCubit>().analyzeVideo(_recordedFile!);
      }
    } else {
      await _initializeControllerFuture;
      await _controller.startVideoRecording();
      setState(() => _isRecording = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VideoAnalysisCubit, VideoAnalysisState>(
      listener: (context, state) {
        if (state is VideoAnalysisCompleted) {
          print('🎯 Navigation triggered with reportId: ${state.reportId}');
          Navigator.pushNamed(
            context,
            Routes.analysisComplete,
            arguments: {
              'reportId': state.reportId ?? 0, // Provide default value if null
              'state': state, // Pass the VideoAnalysisCompleted state
            },
          );
        }
      },
      builder: (context, state) {
        if (state is VideoAnalysisError) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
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
            ),
          );
        } else if (state is VideoAnalysisUploading) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        } else if (state is VideoAnalysisProcessing) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: AnalysisProgress(
              progress: state.status.progress,
              stage: state.status.currentStage,
            ),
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
                              ? const Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: CircularProgressIndicator(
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
                return CircularProgressIndicator(color: AppColors.primary);
              }
            },
          ),
        );
      },
    );
  }
}
