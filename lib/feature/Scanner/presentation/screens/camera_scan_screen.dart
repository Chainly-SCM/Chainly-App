// package:chainly/feature/scanner/presentation/pages/camera_scan_screen.dart
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class CameraScanScreen extends StatefulWidget {
  const CameraScanScreen({super.key});

  @override
  State<CameraScanScreen> createState() => _CameraScanScreenState();
}

class _CameraScanScreenState extends State<CameraScanScreen> {
  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR')),
      body: MobileScanner(
        onDetect: (capture) {
          if (scanned) return;
          final List<Barcode> barcodes = capture.barcodes;
          final String? raw = barcodes.isNotEmpty
              ? barcodes.first.rawValue
              : null;

          if (raw != null) {
            scanned = true;
            // parse order id from raw string; adjust parsing according to your QR content
            final parsed = int.tryParse(raw) ?? _extractOrderIdFromText(raw);
            if (parsed != null) {
              print('Scanned orderId: $parsed from QR: $raw');
              Navigator.pop(context, parsed);
            } else {
              // show error and allow retry
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Scan Error'),
                  content: const Text('Order id not found in QR.'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        setState(() {
                          scanned = false;
                        });
                      },
                      child: const Text('Retry'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ],
                ),
              );
            }
          }
        },
      ),
    );
  }

  int? _extractOrderIdFromText(String text) {
    // attempt to find first integer in text
    final reg = RegExp(r'\d+');
    final match = reg.firstMatch(text);
    if (match != null) {
      return int.tryParse(match.group(0)!);
    }
    return null;
  }
}
