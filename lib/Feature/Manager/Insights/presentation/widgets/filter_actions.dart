// components/filter_actions.dart
import 'package:chainly/Core/helpers/exports.dart';
import 'package:flutter/material.dart';

class FilterActions extends StatelessWidget {
  final VoidCallback onCancel;
  final VoidCallback onApply;

  const FilterActions({
    super.key,
    required this.onCancel,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _buildCancelButton()),
        const SizedBox(width: 12),
        Expanded(child: _buildApplyButton()),
      ],
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      height: 50,
      child: OutlinedButton(
        onPressed: onCancel,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black87,
          side: BorderSide(color: Colors.grey.shade400, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Cancel',
          style: AppTextStyles.urbanist16Bold(color: Colors.black87),
        ),
      ),
    );
  }

  Widget _buildApplyButton() {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: onApply,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Apply Filter',
          style: AppTextStyles.urbanist16Bold(color: Colors.white),
        ),
      ),
    );
  }
}
