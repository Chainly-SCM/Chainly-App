import 'dart:io';
import 'package:dio/dio.dart';
import 'package:chainly/core/helpers/app_initializer.dart';

/// Determines if an error is expected and shouldn't be reported to Sentry
class ErrorHandler {
  static const Set<String> _expectedErrorTypes = {
    'NetworkException',
    'TimeoutException',
    'SocketException',
    'HttpException',
    'ClientException',
    'ConnectionRefusedException',
  };

  /// Check if error is expected and should be ignored
  static bool isExpectedError(Object error) {
    final errorType = error.runtimeType.toString();

    // Network errors are expected
    if (error is DioException &&
        error.type == DioExceptionType.connectionTimeout) {
      return true;
    }

    if (error is SocketException || error is HttpException) {
      return true;
    }

    if (_expectedErrorTypes.contains(errorType)) {
      return true;
    }

    return false;
  }

  /// Check if error is critical (should always be reported)
  static bool isCriticalError(Object error) {
    if (error is AppInitializationException) {
      return true;
    }
    return false;
  }

  /// Get error severity for Sentry
  static String getErrorSeverity(Object error) {
    if (isCriticalError(error)) return 'fatal';
    if (isExpectedError(error)) return 'info';
    return 'error';
  }

  /// Get user-friendly error message
  static String getUserMessage(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return 'Connection timeout. Please check your internet connection.';
        case DioExceptionType.receiveTimeout:
          return 'Server is taking too long to respond. Please try again.';
        case DioExceptionType.badResponse:
          return 'Server error: ${error.response?.statusCode}';
        default:
          return 'Network error occurred. Please try again.';
      }
    }

    if (error is AppInitializationException) {
      return 'Failed to initialize app. Please restart.';
    }

    return 'An unexpected error occurred. Please try again.';
  }
}
