// components/date_validation_error.dart
import 'package:flutter/material.dart';

class DateValidationError extends StatelessWidget {
  const DateValidationError({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Text(
        'Start date cannot be after end date',
        style: TextStyle(
          color: Colors.red.shade700,
          fontSize: 12,
        ),
      ),
    );
  }
}