import 'dart:io';

import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';

class QRDetector {
  final BarcodeScanner _scanner = BarcodeScanner();

  Future<String?> detectQR(img.Image crop) async {
    try {
      final dir = await getTemporaryDirectory();
      final file = File(
          '${dir.path}/qr_crop_${DateTime.now().microsecondsSinceEpoch}.png');
      final bytes = img.encodePng(crop);
      await file.writeAsBytes(bytes);

      final inputImage = InputImage.fromFilePath(file.path);
      final barcodes = await _scanner.processImage(inputImage);

      if (barcodes.isNotEmpty) {
        return barcodes.first.rawValue?.trim();
      }
    } catch (e) {
      // ignore: avoid_print
      print('QR detection error: $e');
    }
    return null;
  }

  void dispose() {
    _scanner.close();
  }
}
