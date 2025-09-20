// package:chainly/feature/scanner/presentation/pages/scanner_screen.dart
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/scanner/data/models/order_status_model.dart';
import 'package:chainly/feature/scanner/data/models/create_order_tracking_request.dart';
import 'location_picker_screen.dart';
import 'camera_scan_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  double? latitude;
  double? longitude;
  String notes = '';
  OrderStatus? selectedStatus;

  @override
  void initState() {
    super.initState();
    // Load statuses
    final cubit = context.read<ScannerCubit>();
    cubit.fetchStatuses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Location field (opens location picker)
            ListTile(
              leading: const Icon(Icons.place),
              title: Text(
                latitude != null
                    ? 'Lat: $latitude, Lng: $longitude'
                    : 'Add Location',
              ),
              trailing: ElevatedButton(
                onPressed: () async {
                  final result = await Navigator.push<Map<String, double>?>(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LocationPickerScreen(),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      latitude = result['lat'];
                      longitude = result['lng'];
                    });
                  }
                },
                child: const Text('Pick'),
              ),
            ),

            const SizedBox(height: 12),

            // Notes
            TextField(
              decoration: const InputDecoration(labelText: 'Any notes?'),
              onChanged: (v) => notes = v,
            ),

            const SizedBox(height: 12),

            // Status dropdown
            BlocBuilder<ScannerCubit, ScannerState>(
              builder: (context, state) {
                if (state is ScannerLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ScannerStatusesLoaded) {
                  return DropdownButton<OrderStatus>(
                    isExpanded: true,
                    hint: const Text('Select status'),
                    value: selectedStatus,
                    items: state.statuses
                        .map(
                          (s) => DropdownMenuItem<OrderStatus>(
                            value: s,
                            child: Text(s.name),
                          ),
                        )
                        .toList(),
                    onChanged: (s) => setState(() => selectedStatus = s),
                  );
                } else if (state is ScannerError) {
                  return Text('Error: ${state.message}');
                }
                return const SizedBox.shrink();
              },
            ),

            const Spacer(),

            // Start scanning button
            ElevatedButton(
              onPressed:
                  (latitude != null &&
                      longitude != null &&
                      selectedStatus != null)
                  ? () async {
                      // Open camera scanner and await scanned orderId
                      final scanned = await Navigator.push<int?>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CameraScanScreen(),
                        ),
                      );

                      if (scanned != null) {
                        // create request
                        final request = CreateOrderTrackingRequest(
                          orderId: scanned,
                          latitude: latitude!,
                          longitude: longitude!,
                          status: selectedStatus!.id,
                          notes: notes,
                        );

                        // call cubit to create
                        context.read<ScannerCubit>().createOrderTracking(
                          request,
                        );

                        // listen for result via BlocListener below (or use bloc listener)
                      }
                    }
                  : null,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                child: Text('Start Scanning'),
              ),
            ),

            const SizedBox(height: 16),
            // show create results
            BlocListener<ScannerCubit, ScannerState>(
              listener: (context, state) {
                if (state is ScannerCreating) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) =>
                        const Center(child: CircularProgressIndicator()),
                  );
                } else {
                  // dismiss any progress dialog
                  if (Navigator.canPop(context))
                    Navigator.popUntil(
                      context,
                      (route) => route.isFirst || route.settings.name == null,
                    );
                }

                if (state is ScannerCreated) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Success'),
                      content: Text(state.message),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                } else if (state is ScannerError) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Error'),
                      content: Text(state.message),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
