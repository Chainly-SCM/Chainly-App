import 'package:chainly/core/error_handling/app_error_type.dart';

/// Holds parsed error details (title, message, type) for display.
class ErrorInfo {
  final String title;
  final String message;
  final AppErrorType type;

  const ErrorInfo({
    required this.title,
    required this.message,
    required this.type,
  });
}
