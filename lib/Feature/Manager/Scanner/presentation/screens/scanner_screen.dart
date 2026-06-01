import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_state.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/order_status_model.dart';

import '../widgets/location_button.dart';
import '../widgets/notes_field.dart';
import '../widgets/status_dropdown.dart';
import '../widgets/start_scan_button.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  double? latitude;
  double? longitude;
  String? address;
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
            verticalSpace(30),
            BackScreenHeader(context, text: "Scan Your Package"),
            const SizedBox(height: 30),

            /// Location picker
            LocationButton(
              latitude: latitude,
              longitude: longitude,
              address: address,
              onLocationPicked: (lat, lng, addr) {
                setState(() {
                  latitude = lat;
                  longitude = lng;
                  address = addr;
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

            const SizedBox(height: 30),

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
                    builder: (_) => centeredCupertinoLoader(),
                  );
                } else if (state is ScannerCreated) {
                  // Close any loading dialog first
                  Navigator.of(context, rootNavigator: true).pop();

                  // Show success message that disappears after 3 seconds
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Order tracking created successfully!',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: const Color(0xFF2C9984),
                      duration: const Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.all(16),
                    ),
                  );

                  // Reset state after showing message
                  context.read<ScannerCubit>().resetState();

                  // Reset only notes for next scan (keep location and status)
                  setState(() {
                    notes = '';
                  });
                } else if (state is ScannerError) {
                  // Close any loading dialog first
                  if (!mounted) return;
                  Navigator.of(context, rootNavigator: true).pop();

                  // Show error message that disappears after 3 seconds
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              state.message.replaceAll('Exception:', '').trim(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: const Color(0xFFE57373),
                      duration: const Duration(seconds: 3),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.all(16),
                    ),
                  );

                  // Reset state after showing message
                  context.read<ScannerCubit>().resetState();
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
