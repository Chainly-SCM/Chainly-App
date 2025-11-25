import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class DetectionResult {
  final Rect rect;
  final String label;
  final double confidence;

  DetectionResult({
    required this.rect,
    required this.label,
    required this.confidence,
  });
}

class ObjectDetector {
  Interpreter? _interpreter;
  List<String> _labels = [];
  
  // Model input/output shapes (adjust based on your model)
  static const int inputSize = 300;
  static const int numDetections = 10;
  static const double confidenceThreshold = 0.5;

  Future<void> loadModel() async {
    try {
      final options = InterpreterOptions()..threads = 4;
      
      // Load model
      _interpreter = await Interpreter.fromAsset(
        'assets/models/detect.tflite',
        options: options,
      );
      
      // Load labels
      final labelData = await rootBundle.loadString('assets/models/labelmap.txt');
      _labels = labelData.split('\n').where((label) => label.isNotEmpty).toList();
      
      print('Model loaded successfully');
      print('Input shape: ${_interpreter!.getInputTensor(0).shape}');
      print('Output shape: ${_interpreter!.getOutputTensor(0).shape}');
    } catch (e) {
      print('Error loading model: $e');
    }
  }

  Future<List<DetectionResult>> detect(CameraImage image) async {
    if (_interpreter == null) return [];

    // Convert CameraImage to Image
    final img.Image convertedImage = _convertCameraImage(image);
    
    // Resize to model input size
    final img.Image resizedImage = img.copyResize(
      convertedImage,
      width: inputSize,
      height: inputSize,
    );

    // Convert to Float32List
    final input = _imageToByteListFloat32(resizedImage);

    // Prepare output buffers
    // Shape: [1, num_detections, 4] for boxes
    final outputLocations = List.generate(
      1,
      (_) => List.generate(
        numDetections,
        (_) => List.filled(4, 0.0),
      ),
    );
    
    // Shape: [1, num_detections] for classes
    final outputClasses = List.generate(
      1,
      (_) => List.filled(numDetections, 0.0),
    );
    
    // Shape: [1, num_detections] for scores
    final outputScores = List.generate(
      1,
      (_) => List.filled(numDetections, 0.0),
    );
    
    // Shape: [1] for number of detections
    final numDetectionsOutput = List.filled(1, 0.0);

    // Run inference
    final outputs = {
      0: outputLocations,
      1: outputClasses,
      2: outputScores,
      3: numDetectionsOutput,
    };

    _interpreter!.runForMultipleInputs([input], outputs);

    // Parse results
    return _parseResults(
      outputLocations[0],
      outputClasses[0],
      outputScores[0],
      image.width.toDouble(),
      image.height.toDouble(),
    );
  }

  img.Image _convertCameraImage(CameraImage image) {
    final int width = image.width;
    final int height = image.height;
    
    final img.Image convertedImage = img.Image(width: width, height: height);
    
    final int uvRowStride = image.planes[1].bytesPerRow;
    final int uvPixelStride = image.planes[1].bytesPerPixel!;
    
    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final int uvIndex = uvPixelStride * (x / 2).floor() + 
                           uvRowStride * (y / 2).floor();
        final int index = y * width + x;
        
        final yp = image.planes[0].bytes[index];
        final up = image.planes[1].bytes[uvIndex];
        final vp = image.planes[2].bytes[uvIndex];
        
        int r = (yp + vp * 1436 / 1024 - 179).round().clamp(0, 255);
        int g = (yp - up * 46549 / 131072 + 44 - vp * 93604 / 131072 + 91)
            .round()
            .clamp(0, 255);
        int b = (yp + up * 1814 / 1024 - 227).round().clamp(0, 255);
        
        convertedImage.setPixelRgba(x, y, r, g, b, 255);
      }
    }
    
    return convertedImage;
  }

  Float32List _imageToByteListFloat32(img.Image image) {
    final convertedBytes = Float32List(1 * inputSize * inputSize * 3);
    final buffer = Float32List.view(convertedBytes.buffer);
    
    int pixelIndex = 0;
    for (int y = 0; y < inputSize; y++) {
      for (int x = 0; x < inputSize; x++) {
        final pixel = image.getPixel(x, y);
        buffer[pixelIndex++] = pixel.r / 255.0;
        buffer[pixelIndex++] = pixel.g / 255.0;
        buffer[pixelIndex++] = pixel.b / 255.0;
      }
    }
    
    return convertedBytes;
  }

  List<DetectionResult> _parseResults(
    List<List<double>> locations,
    List<double> classes,
    List<double> scores,
    double imageWidth,
    double imageHeight,
  ) {
    final List<DetectionResult> detections = [];

    for (int i = 0; i < numDetections; i++) {
      if (scores[i] > confidenceThreshold) {
        final rect = Rect.fromLTRB(
          locations[i][1] * imageWidth,
          locations[i][0] * imageHeight,
          locations[i][3] * imageWidth,
          locations[i][2] * imageHeight,
        );

        final classIndex = classes[i].toInt();
        final label = classIndex < _labels.length 
            ? _labels[classIndex] 
            : 'Unknown';

        detections.add(DetectionResult(
          rect: rect,
          label: label,
          confidence: scores[i],
        ));
      }
    }

    return detections;
  }

  void dispose() {
    _interpreter?.close();
  }
}
