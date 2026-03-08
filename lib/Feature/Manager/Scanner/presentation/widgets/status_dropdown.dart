import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_state.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/order_status_model.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';

class StatusDropdown extends StatelessWidget {
  final OrderStatus? selectedStatus;
  final Function(OrderStatus?) onChanged;

  const StatusDropdown({
    super.key,
    required this.selectedStatus,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ScannerCubit, ScannerState>(
      builder: (context, state) {
        if (state is ScannerLoading) {
          return centeredCupertinoLoader();
        } else if (state is ScannerStatusesLoaded) {
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton2<OrderStatus>(
                isExpanded: true,
                hint: const Text('Select status'),
                value: selectedStatus,
                items: state.statuses
                    .map(
                      (s) => DropdownMenuItem<OrderStatus>(
                        value: s,
                        child: Text(
                          s.name,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: onChanged,
                dropdownStyleData: DropdownStyleData(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          );
        } else if (state is ScannerError) {
          return AppErrorWidget.fromError(
            error: state.message,
            compact: true,
            onRetry: () => context.read<ScannerCubit>().fetchStatuses(),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
