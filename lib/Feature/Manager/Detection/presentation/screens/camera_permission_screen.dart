import 'package:camera/camera.dart';
import 'package:chainly/Core/di/dependency_injection.dart';
import 'package:chainly/Core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/video_record_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CameraPermissionScreen extends StatefulWidget {
  final int productionLineId;

  const CameraPermissionScreen({super.key, required this.productionLineId});

  @override
  State<CameraPermissionScreen> createState() => _CameraPermissionScreenState();
}

class _CameraPermissionScreenState extends State<CameraPermissionScreen> {
  List<CameraDescription>? cameras;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      cameras = await availableCameras();
      if (cameras != null && cameras!.isNotEmpty) {
        setState(() {
          isLoading = false;
        });
        // Automatically navigate to video recorder with the first camera (usually back camera)
        _navigateToRecorder();
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'No cameras available';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error accessing camera: $e';
      });
    }
  }

  void _navigateToRecorder() {
    if (cameras != null && cameras!.isNotEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => BlocProvider<VideoAnalysisCubit>(
            create: (_) => VideoAnalysisCubit(
              getIt<VideoAnalysisRepository>(),
              getIt<ReportsRepository>(),
              productionLineId: widget.productionLineId,
            ),
            child: VideoRecorderScreen(
              camera: cameras!.first,
              productionLineId: widget.productionLineId,
              reportsRepository: getIt<ReportsRepository>(),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: isLoading
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  centeredCupertinoLoader(),
                  const SizedBox(height: 16),
                  const Text(
                    'Initializing camera...',
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ],
              )
            : errorMessage != null
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.camera_alt_outlined,
                    color: Colors.white,
                    size: 64,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Go Back'),
                  ),
                ],
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}
