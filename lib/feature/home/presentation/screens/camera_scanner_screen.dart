import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:chainly/feature/home/logic/statuses/order_status_cubit.dart';

class CameraScannerScreen extends StatefulWidget {
  final int selectedStatusId; // 👈 البارامتر الوحيد

  const CameraScannerScreen({
    super.key,
    required this.selectedStatusId,
  });

  @override
  State<CameraScannerScreen> createState() => _CameraScannerScreenState();
}

class _CameraScannerScreenState extends State<CameraScannerScreen> {
  String? barcode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// الكاميرا
          MobileScanner(
            controller: MobileScannerController(
              facing: CameraFacing.back,
              detectionSpeed: DetectionSpeed.normal,
            ),
           onDetect: (capture) {
  for (final code in capture.barcodes) {
    final scannedValue = code.rawValue;
    setState(() => barcode = scannedValue);
    debugPrint("Scanned: $scannedValue");

    // 👇 استدعاء الكيوبت للتعامل مع الباركود
    context.read<OrderStatusCubit>().handleScannedOrder(
      statusId: widget.selectedStatusId,
      barcode: barcode!,
    );
  }
},

          ),

          /// زر الرجوع
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),

          /// العلامة المائية والمربع
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.qr_code_scanner, size: 60, color: Colors.amber),
                const SizedBox(height: 8),
                const Text(
                  "Scan QR/Barcode",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ],
            ),
          ),

          /// النتيجة
          if (barcode != null)
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                color: Colors.black54,
                padding: const EdgeInsets.all(12),
                child: Text(
                  "Result: $barcode",
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
