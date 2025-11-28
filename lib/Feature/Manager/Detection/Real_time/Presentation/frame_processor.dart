// lib/screens/defect_detection/frame_processor.dart
import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/detection_utils.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/models/product_detection.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/models/product_track.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/database_service.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/models_constant.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/qr_detector.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/services/yolo_detector.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;


class FrameProcessor {
  final YoloDetector cartonDetector;
  final YoloDetector defectDetector;
  final QRDetector qrDetector;
  final DatabaseService dbService;
  final String sessionId;

  final Map<String, ProductTrack> tracks = {};
  int frameIndex = 0;

  FrameProcessor({
    required this.cartonDetector,
    required this.defectDetector,
    required this.qrDetector,
    required this.dbService,
    required this.sessionId,
  });

  Future<ProcessedFrame> processFrame(CameraImage cameraImage) async {
    frameIndex++;

    final image = _convertCameraImage(cameraImage);
    final detections = <ProductDetection>[];

    // YOLO carton
    final cartonBoxes = cartonDetector.detect(image);

    if (cartonBoxes.isEmpty) {
      await _handleDisappearedProducts();
      return ProcessedFrame(image, detections);
    }

    final framePng = _cameraImageToPng(cameraImage);

    for (final cartonBox in cartonBoxes) {
      if (cartonBox.confidence < ModelConstants.cartonConf) continue;

      // Expand + crop carton
      final expandedBox = DetectionUtils.expandBox(
        cartonBox.rect,
        image.width,
        image.height,
      );
      final crop = DetectionUtils.cropImage(image, expandedBox);

      // YOLO defects
      final defectBoxes = defectDetector.detect(crop);
      final validDefects = defectBoxes
          .where((d) => d.confidence >= ModelConstants.defectConf)
          .toList();

      // Global defect boxes
      final globalDefectBoxes = validDefects
          .map(
            (d) => Rect.fromLTRB(
              expandedBox.left + d.rect.left,
              expandedBox.top + d.rect.top,
              expandedBox.left + d.rect.right,
              expandedBox.top + d.rect.bottom,
            ),
          )
          .toList();

      final defectCount = validDefects.length;
      final statusNow = defectCount > 0 ? 'defect' : 'ok';

      // QR
      final qrCode = await qrDetector.detectQR(crop);
      if (qrCode == null) continue;

      // Track update
      await _updateTrack(
        qrCode: qrCode,
        box: cartonBox.rect,
        statusNow: statusNow,
        defectCount: defectCount,
        globalDefectBoxes: globalDefectBoxes,
      );

      final info = tracks[qrCode]!;
      final finalStatus = DetectionUtils.computeFinalStatus(info);

      detections.add(
        ProductDetection(
          qrCode: qrCode,
          box: cartonBox.rect,
          defectBoxes: globalDefectBoxes,
          status: finalStatus,
        ),
      );
    }

    await _handleDisappearedProducts();
    return ProcessedFrame(image, detections);
  }

  Future<void> _updateTrack({
    required String qrCode,
    required Rect box,
    required String statusNow,
    required int defectCount,
    required List<Rect> globalDefectBoxes,
  }) async {
    if (!tracks.containsKey(qrCode)) {
      tracks[qrCode] = ProductTrack(
        box: box,
        firstSeen: frameIndex,
        lastSeen: frameIndex,
        framesSeen: 1,
        defectFrames: statusNow == 'defect' ? 1 : 0,
        maxDefects: defectCount,
      );
    } else {
      final info = tracks[qrCode]!;
      info.box = box;
      info.lastSeen = frameIndex;
      info.framesSeen++;

      if (statusNow == 'defect') {
        info.defectFrames++;
      }
      if (defectCount > info.maxDefects) {
        info.maxDefects = defectCount;
      }
    }
  }

  Future<void> _handleDisappearedProducts() async {
    final toRemove = <String>[];

    for (final entry in tracks.entries) {
      final qr = entry.key;
      final info = entry.value;

      if (frameIndex - info.lastSeen > ModelConstants.maxDisappear) {
        final finalStatus = DetectionUtils.computeFinalStatus(info);

        await dbService.saveOrUpdateProduct(
          productId: qr,
          sessionId: sessionId,
          info: info,
          finalStatus: finalStatus,
        );

        toRemove.add(qr);
      }
    }

    for (final k in toRemove) {
      tracks.remove(k);
    }
  }

  Future<void> flushAllTracks() async {
    for (final entry in tracks.entries) {
      final qr = entry.key;
      final info = entry.value;

      final finalStatus = DetectionUtils.computeFinalStatus(info);

      await dbService.saveOrUpdateProduct(
        productId: qr,
        sessionId: sessionId,
        info: info,
        finalStatus: finalStatus,
      );
    }
    tracks.clear();
  }

  img.Image _convertCameraImage(CameraImage cameraImage) {
    final width = cameraImage.width;
    final height = cameraImage.height;
    final image = img.Image(width: width, height: height);
    final plane = cameraImage.planes[0];

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final index = y * width + x;
        final gray = plane.bytes[index];
        image.setPixelRgb(x, y, gray, gray, gray);
      }
    }

    return image;
  }

  Uint8List _cameraImageToPng(CameraImage cameraImage) {
    final image = _convertCameraImage(cameraImage);
    return Uint8List.fromList(img.encodePng(image));
  }
}
