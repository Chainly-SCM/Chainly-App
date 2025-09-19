import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/analysis/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/analysis/data/models/product_lines/product_line_model.dart';
import 'package:chainly/feature/home/logic/statuses/order_status_cubit.dart';
import 'package:chainly/feature/home/presentation/screens/camera_scanner_screen.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/di/dependency_injection.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  ProductLine? selectedProductLine;
  final TextEditingController notesController = TextEditingController();
  bool isDropdownOpen = false;

  int? selectedStatusId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scanner")),
      body: BlocProvider(
        create: (_) => getIt<OrderStatusCubit>()..fetchOrderStatuses(),
        child: BlocBuilder<OrderStatusCubit, OrderStatusState>(
          builder: (context, state) {
            if (state is OrderStatusLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is OrderStatusError) {
              return Center(
                child: Text(
                  state.message,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            } else if (state is OrderStatusLoaded) {
              final statuses = state.statuses;

              if (statuses.isEmpty) {
                return _emptyDropdown();
              }

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Select Order Status:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonHideUnderline(
                      child: DropdownButton2<int>(
                        hint: const Text("Select status"),
                        value: selectedStatusId,
                        items: statuses.map((status) {
                          final int id = status.id is int
                              ? status.id
                              : int.tryParse(status.id.toString()) ?? 0;

                          return DropdownMenuItem<int>(
                            value: id,
                            child: Text(status.name ?? 'Unknown'),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedStatusId = value;
                          });
                        },
                        buttonStyleData: const ButtonStyleData(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          height: 55,
                        ),
                        dropdownStyleData: DropdownStyleData(
                          maxHeight: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: selectedStatusId != null
                          ? () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CameraScannerScreen(
                                    selectedStatusId: selectedStatusId!,
                                  ),
                                ),
                              );
                            }
                          : null,
                      icon: const Icon(Icons.camera_alt),
                      label: const Text("Open Scanner"),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _emptyDropdown() => Container(
    height: 55,
    padding: const EdgeInsets.symmetric(horizontal: 14),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: Colors.grey.shade400),
      color: Colors.grey.shade50,
    ),
    child: const Row(
      children: [
        Icon(Icons.info_outline),
        SizedBox(width: 8),
        Text("No statuses available"),
      ],
    ),
  );
}
