// lib/utils/detection_utils.dart
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;

import 'package:chainly/Feature/Manager/Detection/Real_time/models/product_track.dart';
class DetectionUtils {
  static double clamp(double value, double min, double max) {
    return value < min ? min : (value > max ? max : value);
  }

  static Rect expandBox(Rect box, int imgWidth, int imgHeight) {
    final width = box.width;
    final height = box.height;

    final padX = width * ModelConstants.expandRatio;
    final padY = height * ModelConstants.expandRatio;

    return Rect.fromLTRB(
      clamp(box.left - padX, 0, imgWidth - 1),
      clamp(box.top - padY, 0, imgHeight - 1),
      clamp(box.right + padX, 0, imgWidth - 1),
      clamp(box.bottom + padY, 0, imgHeight - 1),
    );
  }

  static img.Image cropImage(img.Image image, Rect rect) {
    return img.copyCrop(
      image,
      x: rect.left.toInt(),
      y: rect.top.toInt(),
      width: rect.width.toInt(),
      height: rect.height.toInt(),
    );
  }

  static String computeFinalStatus(ProductTrack info) {
    final frames = info.framesSeen;
    final defectFrames = info.defectFrames;
    final maxDefects = info.maxDefects;

    // Very short track: 1–3 frames
    if (frames <= 3) {
      return defectFrames > 0 ? 'defect' : 'ok';
    }
    if (frames == 0) return 'ok';

    final ratio = defectFrames / frames;

    if (ratio >= 0.3) return 'defect';
    if (defectFrames == 0) return 'ok';
    if (maxDefects >= 2) return 'defect';

    return 'ok';
  }
}
