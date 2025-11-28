// lib/models/product_detection.dart
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

class ProductDetection {
  final String qrCode;
  final Rect box;
  final List<Rect> defectBoxes;
  final String status;

  ProductDetection({
    required this.qrCode,
    required this.box,
    required this.defectBoxes,
    required this.status,
  });
}

class ProcessedFrame {
  final img.Image image;
  final List<ProductDetection> detections;

  ProcessedFrame(this.image, this.detections);
}
