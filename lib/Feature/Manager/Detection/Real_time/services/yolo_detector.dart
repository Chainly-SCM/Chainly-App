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
/// This YoloDetector is adapted to a TFLite model whose output shape was inspected
/// from Python as something like:
///   [1, 5, 8400]
/// or possibly:
///   [1, 8400, 5]
///
/// where:
///   5     = [x_center, y_center, width, height, confidence]
///   8400  = number of candidate boxes
///
/// We read the output as a flat Float32List and then reshape it ourselves,
/// to avoid nested-list shape issues and RangeErrors from tflite_flutter.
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

    // ========== 1) Prepare input ==========
    final inputShape = _interpreter!.getInputTensor(0).shape;
    // Expected 4D: NHWC [1,H,W,3] or NCHW [1,3,H,W]
    final bool isNCHW = inputShape.length == 4 && inputShape[1] == 3;
    final int inputSize = isNCHW ? inputShape[2] : inputShape[1];

    final resized = img.copyResize(image, width: inputSize, height: inputSize);
    final input = _imageToByteListFloat32(resized, inputShape);

    // ========== 2) Inspect output shape ==========
    final outputTensor = _interpreter!.getOutputTensor(0);
    final outputShape = outputTensor.shape; // e.g. [1, 5, 8400] or [1, 8400, 5]

    if (ModelConstants.debugYoloShapes) {
      // ignore: avoid_print
      print('YOLO outputShape = $outputShape');
    }

    if (outputShape.length != 3 || outputShape[0] != 1) {
      // ignore: avoid_print
      print(
        '❌ Unexpected YOLO outputShape (rank != 3 or batch != 1): '
        '$outputShape',
      );
      return [];
    }

    // نسمح بحالتين:
    //  [1, 5, 8400]  => attrsFirst = true
    //  [1, 8400, 5]  => attrsFirst = false
    late int numAttrs;
    late int numBoxes;
    late bool attrsFirst;

    if (outputShape[1] == 5) {
      // [1, 5, 8400]
      attrsFirst = true;
      numAttrs = outputShape[1]; // 5
      numBoxes = outputShape[2];
    } else if (outputShape[2] == 5) {
      // [1, 8400, 5]
      attrsFirst = false;
      numAttrs = outputShape[2]; // 5
      numBoxes = outputShape[1];
    } else {
      // ignore: avoid_print
      print('❌ YOLO outputShape does not contain attrs=5: $outputShape');
      return [];
    }

    // ========== 3) Flat output buffer instead of nested lists ==========
    final int flatLength = numAttrs * numBoxes;
    final outputFlat = Float32List(flatLength);

    _interpreter!.run(input, outputFlat);

    // ========== 4) Reshape flat buffer to [numBoxes][numAttrs] ==========
    final detectionsRaw = List.generate(
      numBoxes,
      (_) => List<double>.filled(numAttrs, 0),
    );

    for (int box = 0; box < numBoxes; box++) {
      for (int a = 0; a < numAttrs; a++) {
        int flatIndex;
        if (attrsFirst) {
          // layout: [1, 5, 8400] => [attr, box]
          flatIndex = a * numBoxes + box;
        } else {
          // layout: [1, 8400, 5] => [box, attr]
          flatIndex = box * numAttrs + a;
        }
        detectionsRaw[box][a] = outputFlat[flatIndex];
      }
    }

    // ========== 5) Convert to DetectionBox ==========
    return _parseYoloOutput(
      detectionsRaw,
      image.width,
      image.height,
      inputSize,
    );
  }

  /// Build a Float32List matching the interpreter input tensor shape.
  /// Accepts either NHWC ([1, H, W, 3]) or NCHW ([1, 3, H, W]).
  Float32List _imageToByteListFloat32(img.Image image, List<int> inputShape) 
  {
    if (inputShape.length != 4) {
      // Fallback: assume NHWC with square input
      final int size = image.width;
      final buffer = Float32List(1 * size * size * 3);
      int idx = 0;
      for (int y = 0; y < size; y++) 
      {
        for (int x = 0; x < size; x++) {
          final p = image.getPixel(x, y);
          final r = p.r / 255.0;
          final g = p.g / 255.0;
          final b = p.b / 255.0;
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
      // layout: [1, C, H, W] -> channel-first
      int idx = 0;
      for (int c = 0; c < 3; c++) {
        for (int y = 0; y < inputSize; y++) {
          for (int x = 0; x < inputSize; x++) {
            final p = image.getPixel(x, y);
            final double value;
            if (c == 0) {
              value = p.r / 255.0;
            } else if (c == 1) {
              value = p.g / 255.0;
            } else {
              value = p.b / 255.0;
            }
            buffer[idx++] = value;
          }
        }
      }
    } else {
      // NHWC: [1, H, W, C] -> row-major, channels-last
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
