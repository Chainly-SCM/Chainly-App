// lib/screens/defect_detection/defect_detection_screen.dart
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/detection_painter.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/frame_processor.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/models/product_detection.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/database_service.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/qr_detector.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/yolo_detector.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:uuid/uuid.dart';

class DefectDetectionScreen extends StatefulWidget {
  const DefectDetectionScreen({super.key});

  @override
  State<DefectDetectionScreen> createState() => _DefectDetectionScreenState();
}

class _DefectDetectionScreenState extends State<DefectDetectionScreen> {
  CameraController? _cameraController;
  FrameProcessor? _processor;
  ProcessedFrame? _currentFrame;
  bool _isProcessing = false;
  double _scaleX = 1.0;
  double _scaleY = 1.0;

  @override
  void initState() {
    super.initState();
    _initializeSystem();
  }

  Future<void> _initializeSystem() async {
    final cameras = await availableCameras();
    final camera = cameras.first;

    _cameraController = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
    );

    await _cameraController!.initialize();

    final cartonDetector = YoloDetector(
      modelPath: ModelConstants.cartonModelPath,
      confidenceThreshold: ModelConstants.cartonConf,
    );
    final defectDetector = YoloDetector(
      modelPath: ModelConstants.defectModelPath,
      confidenceThreshold: ModelConstants.defectConf,
    );

    await cartonDetector.initialize();
    await defectDetector.initialize();

    final qrDetector = QRDetector();
    final dbService = DatabaseService();
    final sessionId = const Uuid().v4();

    _processor = FrameProcessor(
      cartonDetector: cartonDetector,
      defectDetector: defectDetector,
      qrDetector: qrDetector,
      dbService: dbService,
      sessionId: sessionId,
    );

    _cameraController!.startImageStream(_processImage);

    final previewSize = _cameraController!.value.previewSize!;
    final screenSize = MediaQueryData.fromWindow(
      WidgetsBinding.instance.window,
    ).size;

    _scaleX = screenSize.width / previewSize.height;
    _scaleY = screenSize.height / previewSize.width;

    // Debug: print preview and scale values
    // ignore: avoid_print
    print(
      'DefectDetectionScreen: previewSize=${previewSize.width}x${previewSize.height} screen=${screenSize.width}x${screenSize.height} scaleX=$_scaleX scaleY=$_scaleY',
    );

    setState(() {});
  }

  Future<void> _processImage(CameraImage image) async {
    if (_isProcessing || _processor == null) return;

    _isProcessing = true;
    try {
      // Debug: announce processing start
      // ignore: avoid_print
      print(
        'DefectDetectionScreen: calling processFrame (processor frameIndex=${_processor?.frameIndex})',
      );

      final frame = await _processor!.processFrame(image);

      // Debug: report detections
      // ignore: avoid_print
      print(
        'DefectDetectionScreen: processed frame (processor frameIndex=${_processor?.frameIndex}) detections=${frame.detections.length}',
      );
      if (mounted) {
        setState(() {
          _currentFrame = frame;
        });
      }
    } catch (e) {
      print('Processing error: $e');
    } finally {
      _isProcessing = false;
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _processor?.flushAllTracks();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Defect Detection')),
      body: Stack(
        children: [
          CameraPreview(_cameraController!),
          if (_currentFrame != null)
            CustomPaint(
              painter: DetectionPainter(
                detections: _currentFrame!.detections,
                scaleX: _scaleX,
                scaleY: _scaleY,
              ),
              size: Size.infinite,
            ),
        ],
      ),
    );
  }
}
