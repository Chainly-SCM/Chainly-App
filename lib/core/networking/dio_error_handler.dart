import 'package:dio/dio.dart';

/// Converts a [DioException] into a user-friendly error message.
String handleDioError(
  DioException dioErr, {
  String defaultMessage = 'Unexpected error occurred.',
}) {
  switch (dioErr.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return 'Connection timeout. Please check your internet connection.';
    case DioExceptionType.badResponse:
      final status = dioErr.response?.statusCode;
      final serverMessage = dioErr.response?.data?['message'] ?? '';
      return serverMessage.isNotEmpty
          ? serverMessage
          : 'Server error (${status ?? 'unknown'}). Please try again.';
    case DioExceptionType.cancel:
      return 'Request was cancelled.';
    case DioExceptionType.badCertificate:
      return 'Invalid server certificate.';
    case DioExceptionType.connectionError:
      return 'Network error. Please check your internet connection.';
    default:
      return defaultMessage;
  }
}
