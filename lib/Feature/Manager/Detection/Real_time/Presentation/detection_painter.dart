// lib/widgets/detection_painter.dart
import 'package:chainly/Feature/Manager/Detection/Real_time/models/product_detection.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:flutter/material.dart';

class DetectionPainter extends CustomPainter {
  final List<ProductDetection> detections;
  final double scaleX;
  final double scaleY;

  DetectionPainter({
    required this.detections,
    required this.scaleX,
    required this.scaleY,
  });

  @override
  void paint(Canvas canvas, Size size) {
    for (final detection in detections) {
      final color = detection.status == 'defect' ? Colors.red : Colors.green;

      final rect = Rect.fromLTRB(
        detection.box.left * scaleX,
        detection.box.top * scaleY,
        detection.box.right * scaleX,
        detection.box.bottom * scaleY,
      );

      final boxPaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;

      canvas.drawRect(rect, boxPaint);

      if (ModelConstants.debugYoloShapes) {
        // ignore: avoid_print
        print(
          'DetectionPainter: drawing rect for qr=${detection.qrCode} status=${detection.status} rect=$rect',
        );
      }

      // draw center marker to help visibility
      final center = Offset(
        (rect.left + rect.right) / 2,
        (rect.top + rect.bottom) / 2,
      );
      final centerPaint = Paint()..color = Colors.yellow;
      canvas.drawCircle(center, 4, centerPaint);

      final textPainter = TextPainter(
        text: TextSpan(
          text: '${detection.qrCode} ${detection.status}',
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            background: Paint()..color = Colors.black54,
          ),
        ),
        textDirection: TextDirection.ltr,
      );
      textPainter.layout();
      textPainter.paint(canvas, Offset(rect.left, rect.top - 20));

      if (detection.status == 'defect') {
        final defectPaint = Paint()
          ..color = Colors.red.withOpacity(0.35)
          ..style = PaintingStyle.fill;

        for (final db in detection.defectBoxes) {
          final dRect = Rect.fromLTRB(
            db.left * scaleX,
            db.top * scaleY,
            db.right * scaleX,
            db.bottom * scaleY,
          );
          canvas.drawRect(dRect, defectPaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant DetectionPainter oldDelegate) => true;
}
