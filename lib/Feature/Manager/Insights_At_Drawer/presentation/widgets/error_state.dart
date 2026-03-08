// widgets/error_state.dart
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:flutter/material.dart';

/// Legacy error state widget - now uses AppErrorWidget internally
/// Consider using AppErrorWidget directly for new code
class ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorState({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return AppErrorWidget.fromError(error: message, onRetry: onRetry);
  }
}
