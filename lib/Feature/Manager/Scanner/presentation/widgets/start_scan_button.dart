import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/presentation/screens/camera_scan_screen.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/create_order_tracking_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/order_status_model.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class StartScanButton extends StatelessWidget {
  final double? latitude;
  final double? longitude;
  final String notes;
  final OrderStatus? selectedStatus;

  const StartScanButton({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.notes,
    required this.selectedStatus,
  });

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      fontsize: 15,
      text: 'Start Scanning',
      onPressed:
          (latitude != null && longitude != null && selectedStatus != null)
          ? () async {
              final scanned = await Navigator.push<int?>(
                context,
                MaterialPageRoute(builder: (_) => const CameraScanScreen()),
              );

              if (scanned != null) {
                final request = CreateOrderTrackingRequest(
                  orderId: scanned,
                  latitude: latitude!,
                  longitude: longitude!,
                  status: selectedStatus!.id,
                  notes: notes,
                );

                context.read<ScannerCubit>().createOrderTracking(request);
              }
            }
          : () {},
    );
  }
}
