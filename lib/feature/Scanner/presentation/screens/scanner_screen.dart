import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/screen_header.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_state.dart';
import 'package:chainly/feature/scanner/data/models/order_status_model.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/location_button.dart';
import '../widgets/notes_field.dart';
import '../widgets/status_dropdown.dart';
import '../widgets/start_scan_button.dart';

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
    context.read<ScannerCubit>().fetchStatuses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            verticalSpace(40),
            ScreenHeader(text: "Scan Your Package"),
            const SizedBox(height: 30),

            /// Location picker
            LocationButton(
              latitude: latitude,
              longitude: longitude,
              onLocationPicked: (lat, lng) {
                setState(() {
                  latitude = lat;
                  longitude = lng;
                });
              },
            ),
            const SizedBox(height: 20),

            /// Notes input
            NotesField(onChanged: (v) => notes = v),
            const SizedBox(height: 12),

            /// Status dropdown
            StatusDropdown(
              selectedStatus: selectedStatus,
              onChanged: (s) => setState(() => selectedStatus = s),
            ),

            const Spacer(),

            /// Start scanning button
            StartScanButton(
              latitude: latitude,
              longitude: longitude,
              notes: notes,
              selectedStatus: selectedStatus,
            ),

            const SizedBox(height: 16),

            /// Bloc Listener for scanner states
            BlocListener<ScannerCubit, ScannerState>(
              listener: (context, state) {
                if (state is ScannerCreating) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    ),
                  );
                } else if (state is ScannerCreated) {
                  if (!mounted) return;
                  Navigator.of(
                    context,
                    rootNavigator: true,
                  ).popUntil((route) => route.isFirst);

                  Future.microtask(() {
                    if (!mounted) return;
                    showCustomDialog(
                      context,
                      title: 'Success',
                      message: 'Order tracking created successfully.',
                      isSuccess: true,
                      onPressed: () {
                        Navigator.of(
                          context,
                          rootNavigator: true,
                        ).pop(); // يغلق الـdialog
                        context.read<ScannerCubit>().resetState();
                      },
                    );
                  });
                } else if (state is ScannerError) {
                  // Close any existing dialogs
                  if (!mounted) return;
                  Navigator.of(
                    context,
                    rootNavigator: true,
                  ).popUntil((route) => route.isFirst);

                  // Show error dialog after closing dialogs
                  Future.microtask(() {
                    if (!mounted) return;
                    showCustomDialog(
                      context,
                      title: 'Error',
                      message: state.message.replaceAll('Exception:', ''),
                      isSuccess: false,
                      onPressed: () {
                        Navigator.of(context).pop(); // close error dialog
                        context.read<ScannerCubit>().resetState();
                      },
                    );
                  });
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
