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

    // Debug: frame start
    // ignore: avoid_print
    print('📌FrameProcessor: starting frame $frameIndex');

    final image = _convertCameraImage(cameraImage);
    final detections = <ProductDetection>[];

    // YOLO carton
    final cartonBoxes = cartonDetector.detect(image);

    // Debug: carton detections
    // ignore: avoid_print
    print(
      'FrameProcessor: frame $frameIndex cartonBoxes=${cartonBoxes.length}',
    );

    if (cartonBoxes.isEmpty) {
      await _handleDisappearedProducts();
      return ProcessedFrame(image, detections);
    }

    // (debug) optionally save PNG of entire frame: use _cameraImageToPng(cameraImage)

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

      // Debug: defect detections for this carton
      // ignore: avoid_print
      print(
        'FrameProcessor: frame $frameIndex carton defectBoxes=${defectBoxes.length} valid=${validDefects.length}',
      );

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
      // Debug: QR read
      // ignore: avoid_print
      print(
        'FrameProcessor: frame $frameIndex QR result=$qrCode statusNow=$statusNow defectCount=$defectCount',
      );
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

      // Debug: added detection
      // ignore: avoid_print
      print(
        'FrameProcessor: frame $frameIndex added detection qr=$qrCode finalStatus=$finalStatus',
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

    final planes = cameraImage.planes;

    // Some CameraImage instances (e.g. when the buffer was abandoned)
    // may contain no planes. Guard against that and return an empty
    // (black) image instead of throwing a RangeError when indexing.
    if (planes.isEmpty) {
      // ignore: avoid_print
      print(
        'FrameProcessor: cameraImage contains no planes, returning empty image',
      );
      return image;
    }

    // If only one plane, assume it's already a grayscale or RGB-like buffer
    if (planes.length == 1) {
      final plane = planes[0];
      final bytes = plane.bytes;
      for (int y = 0; y < height; y++) {
        for (int x = 0; x < width; x++) {
          final index = y * width + x;
          if (index >= bytes.length) continue;
          final gray = bytes[index];
          image.setPixelRgb(x, y, gray, gray, gray);
        }
      }
      return image;
    }

    // YUV420 (most Android devices) - handle rowStride and pixelStride
    final planeY = planes[0];
    final planeU = planes.length > 1 ? planes[1] : null;
    final planeV = planes.length > 2 ? planes[2] : null;

    final yBytes = planeY.bytes;
    final yRowStride = planeY.bytesPerRow;
    final yPixelStride = planeY.bytesPerPixel ?? 1;

    final uBytes = planeU?.bytes;
    final vBytes = planeV?.bytes;
    final uRowStride = planeU?.bytesPerRow ?? 0;
    final vRowStride = planeV?.bytesPerRow ?? 0;
    final uPixelStride = planeU?.bytesPerPixel ?? 1;
    final vPixelStride = planeV?.bytesPerPixel ?? 1;

    for (int y = 0; y < height; y++) {
      final uvRow = (y / 2).floor();
      for (int x = 0; x < width; x++) {
        try {
          final yIndex = y * yRowStride + x * yPixelStride;
          final yp = yBytes[yIndex] & 0xff;

          // uv indices
          final uvCol = (x / 2).floor();
          int uIndex = uvRow * uRowStride + uvCol * uPixelStride;
          int vIndex = uvRow * vRowStride + uvCol * vPixelStride;

          int up = 128;
          int vp = 128;
          if (uBytes != null && uIndex < uBytes.length)
            up = uBytes[uIndex] & 0xff;
          if (vBytes != null && vIndex < vBytes.length)
            vp = vBytes[vIndex] & 0xff;

          // YUV -> RGB
          final double yD = yp.toDouble();
          final double uD = up - 128.0;
          final double vD = vp - 128.0;

          int r = (yD + 1.402 * vD).round();
          int g = (yD - 0.344136 * uD - 0.714136 * vD).round();
          int b = (yD + 1.772 * uD).round();

          r = r.clamp(0, 255);
          g = g.clamp(0, 255);
          b = b.clamp(0, 255);

          image.setPixelRgb(x, y, r, g, b);
        } catch (e) {
          // if we get out-of-range indexing, skip pixel
          continue;
        }
      }
    }

    return image;
  }

  // ignore: unused_element
  Uint8List _cameraImageToPng(CameraImage cameraImage) {
    final image = _convertCameraImage(cameraImage);
    return Uint8List.fromList(img.encodePng(image));
  }
}
