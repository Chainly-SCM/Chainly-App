// lib/services/yolo_detector.dart
import 'dart:typed_data';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:flutter/material.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class DetectionBox {
  final Rect rect;
  final double confidence;

  DetectionBox(this.rect, this.confidence);
}

///
/// This YoloDetector is adapted to a TFLite model with output shape:
///   [1, 5, 8400]
/// where:
///   5     = [x_center, y_center, width, height, confidence]
///   8400  = number of candidate boxes
///
/// If you export a different model with another output shape,
/// you must adjust `detect()` and `_parseYoloOutput()` accordingly.
///
class YoloDetector {
  Interpreter? _interpreter;
  final String modelPath;
  final double confidenceThreshold;

  YoloDetector({required this.modelPath, required this.confidenceThreshold});

  Future<void> initialize() async {
    try {
      _interpreter = await Interpreter.fromAsset(modelPath);

      if (ModelConstants.debugYoloShapes) {
        final outputs = _interpreter!.getOutputTensors();
        for (final t in outputs) {
          // ignore: avoid_print
          print(
            '✅ YOLO OUTPUT: name=${t.name}, shape=${t.shape}, type=${t.type}',
          );
        }
      }
    } catch (e) {
      // ignore: avoid_print
      print('❌ YoloDetector.initialize ERROR for $modelPath: $e');
      _interpreter = null;
    }
  }

  List<DetectionBox> detect(img.Image image) {
    if (_interpreter == null) {
      // ignore: avoid_print
      print(
        'YoloDetector.detect called but interpreter is null for $modelPath',
      );
      return [];
    }

    // نفترض الـ input: [1, H, W, 3] و H = W = inputSize
    final inputShape = _interpreter!.getInputTensor(0).shape;
    // inputShape expected to be 4D: [1, H, W, 3] (NHWC) or [1, 3, H, W] (NCHW)
    final bool isNCHW = inputShape.length == 4 && inputShape[1] == 3;
    final int inputSize = isNCHW ? inputShape[2] : inputShape[1];
    final resized = img.copyResize(image, width: inputSize, height: inputSize);

    final input = _imageToByteListFloat32(resized, inputShape);

    // ====== OUTPUT SHAPE: [1, 5, 8400] ======
    final outputTensor = _interpreter!.getOutputTensor(0);
    final outputShape = outputTensor.shape; // [1, 5, 8400]

    if (outputShape.length != 3 || outputShape[0] != 1 || outputShape[1] != 5) {
      if (ModelConstants.debugYoloShapes) {
        // ignore: avoid_print
        print(
          '❌ Unexpected YOLO output shape: $outputShape (expected [1, 5, 8400]).',
        );
      }
      return [];
    }

    final numAttrs = outputShape[1]; // 5
    final numBoxes = outputShape[2]; // 8400

    // نبني output كـ [1][5][8400]
    final output = List.generate(
      1,
      (_) => List.generate(numAttrs, (_) => List<double>.filled(numBoxes, 0)),
    );

    _interpreter!.run(input, output);

    // نحوله لـ [numBoxes][numAttrs] = [8400][5]
    final List<List<double>> detectionsRaw = List.generate(
      numBoxes,
      (_) => List<double>.filled(numAttrs, 0),
    );

    for (int b = 0; b < numBoxes; b++) {
      for (int a = 0; a < numAttrs; a++) {
        detectionsRaw[b][a] = output[0][a][b];
      }
    }

    return _parseYoloOutput(
      detectionsRaw,
      image.width,
      image.height,
      inputSize,
    );
  }

  // Builds a Float32List matching the interpreter input tensor shape.
  // Accepts either NHWC ([1, H, W, 3]) or NCHW ([1, 3, H, W]).
  Float32List _imageToByteListFloat32(img.Image image, List<int> inputShape) {
    if (inputShape.length != 4) {
      // Fallback: assume NHWC with square input
      final int size = image.width;
      final buffer = Float32List(1 * size * size * 3);
      int idx = 0;
      for (int y = 0; y < size; y++) {
        for (int x = 0; x < size; x++) {
          final p = image.getPixel(x, y);
          final r = (p.r) / 255.0;
          final g = (p.g) / 255.0;
          final b = (p.b) / 255.0;
          buffer[idx++] = r;
          buffer[idx++] = g;
          buffer[idx++] = b;
        }
      }
      return buffer;
    }

    final bool isNCHW = inputShape[1] == 3;
    final int inputSize = isNCHW ? inputShape[2] : inputShape[1];
    final int numElements = inputShape.reduce((a, b) => a * b);
    final buffer = Float32List(numElements);

    if (isNCHW) {
      // layout: [1, C, H, W] -> fill channel-first
      int idx = 0;
      for (int c = 0; c < 3; c++) {
        for (int y = 0; y < inputSize; y++) {
          for (int x = 0; x < inputSize; x++) {
            final p = image.getPixel(x, y);
            final value = (c == 0 ? p.r : (c == 1 ? p.g : p.b)) / 255.0;
            buffer[idx++] = value;
          }
        }
      }
    } else {
      // NHWC: [1, H, W, C] -> fill row-major with channels last
      int idx = 0;
      for (int y = 0; y < inputSize; y++) {
        for (int x = 0; x < inputSize; x++) {
          final p = image.getPixel(x, y);
          buffer[idx++] = p.r / 255.0;
          buffer[idx++] = p.g / 255.0;
          buffer[idx++] = p.b / 255.0;
        }
      }
    }

    return buffer;
  }

  List<DetectionBox> _parseYoloOutput(
    List<List<double>> detections,
    int imgWidth,
    int imgHeight,
    int inputSize,
  ) {
    final results = <DetectionBox>[];

    // كل det: [x_center, y_center, w, h, conf]
    for (final det in detections) {
      if (det.length < 5) continue;

      final conf = det[4];
      if (conf < confidenceThreshold) continue;

      final xCenter = det[0] * imgWidth / inputSize;
      final yCenter = det[1] * imgHeight / inputSize;
      final width = det[2] * imgWidth / inputSize;
      final height = det[3] * imgHeight / inputSize;

      final left = xCenter - width / 2;
      final top = yCenter - height / 2;
      final right = left + width;
      final bottom = top + height;

      results.add(DetectionBox(Rect.fromLTRB(left, top, right, bottom), conf));
    }

    return results;
  }

  void dispose() {
    _interpreter?.close();
  }
}
