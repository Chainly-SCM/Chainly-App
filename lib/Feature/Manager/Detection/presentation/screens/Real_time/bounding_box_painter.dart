import 'package:flutter/material.dart';
import 'object_detector.dart';

class BoundingBoxPainter extends CustomPainter {
  final List<DetectionResult> detections;
  final Size imageSize;

  BoundingBoxPainter({
    required this.detections,
    required this.imageSize,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
    );

    for (final detection in detections) {
      // Scale coordinates to screen size
      final scaleX = size.width / imageSize.width;
      final scaleY = size.height / imageSize.height;

      final rect = Rect.fromLTRB(
        detection.rect.left * scaleX,
        detection.rect.top * scaleY,
        detection.rect.right * scaleX,
        detection.rect.bottom * scaleY,
      );

      // Draw bounding box
      paint.color = _getColorForClass(detection.label);
      canvas.drawRect(rect, paint);

      // Draw label background
      final labelText = '${detection.label} ${(detection.confidence * 100).toStringAsFixed(0)}%';
      textPainter.text = TextSpan(
        text: labelText,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      );
      textPainter.layout();

      final labelRect = Rect.fromLTWH(
        rect.left,
        rect.top - 25,
        textPainter.width + 10,
        25,
      );

      canvas.drawRect(
        labelRect,
        Paint()..color = paint.color,
      );

      // Draw label text
      textPainter.paint(
        canvas,
        Offset(rect.left + 5, rect.top - 22),
      );
    }
  }

  Color _getColorForClass(String label) {
    final colors = [
      Colors.red,
      Colors.green,
      Colors.blue,
      Colors.yellow,
      Colors.purple,
      Colors.orange,
      Colors.pink,
      Colors.teal,
    ];
    
    return colors[label.hashCode % colors.length];
  }

  @override
  bool shouldRepaint(BoundingBoxPainter oldDelegate) {
    return oldDelegate.detections != detections;
  }
}