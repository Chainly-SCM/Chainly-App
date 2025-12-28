import 'package:chainly/core/networking/api_error.dart';
import 'package:dio/dio.dart';

class ApiExceptions {
  static ApiError handleError(
    DioException error, {
    String defaultMessage = 'An unexpected error occurred. Please try again.',
  }) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (statusCode != null && data != null) {
      // If backend returned a map with a 'message' field, use it.
      if (data is Map<String, dynamic> && data['message'] != null) {
        return ApiError(
          message: data['message'].toString(),
          statusCode: statusCode,
        );
      }

      // If backend returned a plain string body, prefer that as the message.
      if (data is String && data.trim().isNotEmpty) {
        return ApiError(message: data, statusCode: statusCode);
      }

      // If backend provided validation errors, consolidate them
      if (data is Map<String, dynamic> && data['errors'] != null) {
        final errors = data['errors'];
        if (errors is Map) {
          final parts = <String>[];
          errors.forEach((key, value) {
            if (value is List) {
              parts.add('${value.join(', ')}');
            } else {
              parts.add(value.toString());
            }
          });
          return ApiError(message: parts.join('\n'), statusCode: statusCode);
        } else {
          return ApiError(message: errors.toString(), statusCode: statusCode);
        }
      }

      // If data is present but didn't match expected shapes, return its string form.
      return ApiError(message: data.toString(), statusCode: statusCode);
    }

    // If there's no response body or status code, fall back to generic messages below.

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(
          message: "Connection timeout. Please check your internet connection.",
        );
      case DioExceptionType.sendTimeout:
        return ApiError(
          message: "Request send timeout. Please try again later.",
        );
      case DioExceptionType.receiveTimeout:
        return ApiError(
          message: "Response receive timeout. Please try again later.",
        );
      case DioExceptionType.connectionError:
        return ApiError(
          message:
              "No internet connection. Please check your Wi-Fi or mobile data.",
        );
      case DioExceptionType.badCertificate:
        return ApiError(
          message: "Security certificate error. Please contact support.",
        );
      case DioExceptionType.cancel:
        return ApiError(message: "Request was cancelled.");
      case DioExceptionType.unknown:
        if (error.error != null &&
            error.error.toString().contains('SocketException')) {
          return ApiError(
            message:
                "No internet connection. Please check your Wi-Fi or mobile data.",
          );
        }
        return ApiError(message: defaultMessage);
      default:
        return ApiError(message: defaultMessage);
    }
  }
}

// if(statusCode == 302) {
//   return ApiError(message: 'The Email is Already Taken');
// }

// print('Error response: ${error.response?.data}');
// print('Status code: $statusCode');
