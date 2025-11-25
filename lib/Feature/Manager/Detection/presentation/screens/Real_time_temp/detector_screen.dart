import 'package:chainly/main.dart';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:isolate';
import 'object_detector.dart';
import 'bounding_box_painter.dart';

class DetectorScreen extends StatefulWidget {
  const DetectorScreen({Key? key}) : super(key: key);

  @override
  State<DetectorScreen> createState() => _DetectorScreenState();
}

class _DetectorScreenState extends State<DetectorScreen> {
  late CameraController _cameraController;
  late ObjectDetector _detector;
  bool _isDetecting = false;
  List<DetectionResult> _detections = [];
  int _frameCount = 0;
  DateTime _lastFrameTime = DateTime.now();
  double _fps = 0.0;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _initializeDetector();
  }

  Future<void> _initializeCamera() async {
    _cameraController = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );

    await _cameraController.initialize();

    if (!mounted) return;

    setState(() {
      _isInitialized = true;
    });

    _cameraController.startImageStream((image) {
      if (!_isDetecting) {
        _isDetecting = true;
        _detectObjects(image);
      }
    });
  }

  Future<void> _initializeDetector() async {
    _detector = ObjectDetector();
    await _detector.loadModel();
  }

  Future<void> _detectObjects(CameraImage image) async {
    final detections = await _detector.detect(image);

    setState(() {
      _detections = detections;
      _updateFPS();
    });

    _isDetecting = false;
  }

  void _updateFPS() {
    _frameCount++;
    final now = DateTime.now();
    final diff = now.difference(_lastFrameTime).inMilliseconds;

    if (diff > 1000) {
      _fps = _frameCount / (diff / 1000);
      _frameCount = 0;
      _lastFrameTime = now;
    }
  }

  @override
  void dispose() {
    _cameraController.dispose();
    _detector.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final size = MediaQuery.of(context).size;
    final scale = size.aspectRatio * _cameraController.value.aspectRatio;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Object Detection'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text('FPS: ${_fps.toStringAsFixed(1)}'),
            ),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Transform.scale(
            scale: scale,
            child: Center(child: CameraPreview(_cameraController)),
          ),
          CustomPaint(
            painter: BoundingBoxPainter(
              detections: _detections,
              imageSize: Size(
                _cameraController.value.previewSize!.height,
                _cameraController.value.previewSize!.width,
              ),
            ),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Detected: ${_detections.length} objects',
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
