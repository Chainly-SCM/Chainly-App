import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart' as tfl;

/// Simple detection model (carton only)
class Detection {
  final double x1;
  final double y1;
  final double x2;
  final double y2;
  final double score;
  final int cls;

  Detection({
    required this.x1,
    required this.y1,
    required this.x2,
    required this.y2,
    required this.score,
    required this.cls,
  });
}

class DetectionPage extends StatefulWidget {
  const DetectionPage({super.key});

  @override
  State<DetectionPage> createState() => _DetectionPageState();
}

class _DetectionPageState extends State<DetectionPage> {
  final ImagePicker _picker = ImagePicker();

  Uint8List? _imageBytes;
  ui.Image? _uiImage;
  List<Detection> _detections = [];

  tfl.Interpreter? _interpreter;
  List<int>? _inputShape;
  List<int>? _outputShape;

  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      // NOTE: adjust path if you use different asset location
      final interpreter = await tfl.Interpreter.fromAsset(
        'assets/models/carton_model.tflite',
      );

      final input = interpreter.getInputTensor(0);
      final output = interpreter.getOutputTensor(0);

      setState(() {
        _interpreter = interpreter;
        _inputShape = input.shape; // [1, 640, 640, 3]
        _outputShape = output.shape; // [1, 5, 8400]
      });

      debugPrint('INPUT SHAPE: ${_inputShape}, TYPE: ${input.type}');
      debugPrint('OUTPUT SHAPE: ${_outputShape}, TYPE: ${output.type}');
    } catch (e) {
      setState(() {
        _error = 'Error loading model: $e';
      });
    }
  }

  Future<void> _pickImage() async {
    if (_interpreter == null) {
      setState(() => _error = 'Model not loaded yet');
      return;
    }

    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );
    if (file == null) return;

    final bytes = await file.readAsBytes();
    final uiImage = await decodeImageFromList(bytes);

    setState(() {
      _imageBytes = bytes;
      _uiImage = uiImage;
      _detections = [];
      _error = null;
    });

    await _runInference(bytes, uiImage.width, uiImage.height);
  }

  Future<void> _runInference(Uint8List bytes, int origW, int origH) async {
    if (_interpreter == null || _inputShape == null || _outputShape == null) {
      return;
    }

    setState(() {
      _busy = true;
      _error = null;
      _detections = [];
    });

    try {
      final interpreter = _interpreter!;
      final inputShape = _inputShape!; // [1, 640, 640, 3]
      final outputShape = _outputShape!; // [1, 5, 8400]

      final modelH = inputShape[1];
      final modelW = inputShape[2];

      // Decode and resize image using package:image
      final img.Image? decoded = img.decodeImage(bytes);
      if (decoded == null) {
        setState(() {
          _error = 'Cannot decode image';
          _busy = false;
        });
        return;
      }

      final img.Image resized = img.copyResize(
        decoded,
        width: modelW,
        height: modelH,
      );

      // Prepare input: [1, H, W, 3], float32, normalized 0..1 (like Python code)
      final input = List.generate(
        1,
        (_) => List.generate(
          modelH,
          (y) => List.generate(modelW, (x) {
            final pixel = resized.getPixel(x, y); // Pixel object
            final r = pixel.r / 255.0;
            final g = pixel.g / 255.0;
            final b = pixel.b / 255.0;
            return [r, g, b];
          }),
        ),
      );

      // Prepare output buffer: [1, 5, 8400] for this model
      final out0 = List.generate(
        outputShape[0],
        (_) => List.generate(
          outputShape[1],
          (_) => List.filled(outputShape[2], 0.0),
        ),
      );

      interpreter.run(input, out0);

      // Parse raw output to detections (carton boxes)
      final detections = _parseDetections(
        out0,
        origW: origW,
        origH: origH,
        modelW: modelW,
        modelH: modelH,
      );

      setState(() {
        _detections = detections;
        _busy = false;
      });
    } catch (e) {
      setState(() {
        _error = 'Error during inference: $e';
        _busy = false;
      });
    }
  }

  /// Parse output tensor of shape [1, 5, 8400] where:
  /// P = out[0] -> shape [5, 8400]
  /// For each i in [0, 8400):
  ///   cx = P[0, i]
  ///   cy = P[1, i]
  ///   w  = P[2, i]
  ///   h  = P[3, i]
  ///   conf = P[4, i]
  ///
  /// cx,cy,w,h are normalized (0..1) relative to model input 640x640.
  /// conf is confidence (0..1).
  List<Detection> _parseDetections(
    List<dynamic> rawOutput, {
    required int origW,
    required int origH,
    required int modelW,
    required int modelH,
  }) {
    const double confThreshold = 0.4; // adjust if needed
    final List<Detection> detections = [];

    // rawOutput: [1][5][8400]
    final out0 = rawOutput[0] as List<dynamic>; // [5][8400]

    final cxList = (out0[0] as List).cast<double>(); // length 8400
    final cyList = (out0[1] as List).cast<double>();
    final wList = (out0[2] as List).cast<double>();
    final hList = (out0[3] as List).cast<double>();
    final confList = (out0[4] as List).cast<double>();

    final int numBoxes = cxList.length;

    final scaleX = origW / modelW;
    final scaleY = origH / modelH;

    for (int i = 0; i < numBoxes; i++) {
      final conf = confList[i];
      if (conf < confThreshold) continue;

      final cx = cxList[i];
      final cy = cyList[i];
      final w = wList[i];
      final h = hList[i];

      // normalized -> model coordinates
      final mx1 = (cx - w / 2.0) * modelW;
      final my1 = (cy - h / 2.0) * modelH;
      final mx2 = (cx + w / 2.0) * modelW;
      final my2 = (cy + h / 2.0) * modelH;

      // model -> original image
      double x1 = mx1 * scaleX;
      double y1 = my1 * scaleY;
      double x2 = mx2 * scaleX;
      double y2 = my2 * scaleY;

      x1 = x1.clamp(0, origW.toDouble());
      y1 = y1.clamp(0, origH.toDouble());
      x2 = x2.clamp(0, origW.toDouble());
      y2 = y2.clamp(0, origH.toDouble());

      if (x2 <= x1 || y2 <= y1) continue;

      detections.add(
        Detection(
          x1: x1,
          y1: y1,
          x2: x2,
          y2: y2,
          score: conf,
          cls: 0, // single class: carton
        ),
      );
    }

    return detections;
  }

  @override
  Widget build(BuildContext context) {
    final uiImage = _uiImage;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carton Detection (TFLite)'),
        actions: [
          if (_busy)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Center(child: CircularProgressIndicator()),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: _imageBytes == null || uiImage == null
                  ? const Text('اختر صورة من الزر بالأسفل')
                  : AspectRatio(
                      aspectRatio: uiImage.width / uiImage.height,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.memory(_imageBytes!, fit: BoxFit.contain),
                          CustomPaint(
                            painter: DetectionPainter(
                              detections: _detections,
                              imageWidth: uiImage.width.toDouble(),
                              imageHeight: uiImage.height.toDouble(),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(_error!, style: const TextStyle(color: Colors.red)),
            ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
              onPressed: _busy ? null : _pickImage,
              icon: const Icon(Icons.photo),
              label: const Text('اختر صورة من المعرض'),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

/// Painter draws detection boxes on top of the image
class DetectionPainter extends CustomPainter {
  final List<Detection> detections;
  final double imageWidth;
  final double imageHeight;

  DetectionPainter({
    required this.detections,
    required this.imageWidth,
    required this.imageHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (detections.isEmpty) return;

    final boxPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..color = const Color(0xFFFF0000); // red

    final textPainter = TextPainter(textDirection: TextDirection.ltr);

    final scaleX = size.width / imageWidth;
    final scaleY = size.height / imageHeight;

    for (final det in detections) {
      final left = det.x1 * scaleX;
      final top = det.y1 * scaleY;
      final right = det.x2 * scaleX;
      final bottom = det.y2 * scaleY;

      final rect = Rect.fromLTRB(left, top, right, bottom);
      canvas.drawRect(rect, boxPaint);

      final label =
          'carton ${(det.score * 100).toStringAsFixed(1)}%'; // single class
      textPainter.text = TextSpan(
        text: label,
        style: const TextStyle(
          color: Colors.red,
          fontSize: 12,
          backgroundColor: Colors.black54,
        ),
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(left, top - textPainter.height));
    }
  }

  @override
  bool shouldRepaint(covariant DetectionPainter oldDelegate) {
    return oldDelegate.detections != detections ||
        oldDelegate.imageWidth != imageWidth ||
        oldDelegate.imageHeight != imageHeight;
  }
}
