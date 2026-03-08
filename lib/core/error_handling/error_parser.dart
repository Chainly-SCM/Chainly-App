import 'package:chainly/core/error_handling/app_error_type.dart';
import 'package:chainly/core/error_handling/error_info.dart';
import 'package:dio/dio.dart';

/// Centralised error-parsing logic.
///
/// Converts [DioException], HTTP status codes, and raw error strings
/// into user-friendly [ErrorInfo] objects.
class ErrorParser {
  const ErrorParser._();

  // ───────────────────────── DioException ─────────────────────────

  /// Parse a [DioException] by its [DioExceptionType] — no string matching.
  static ErrorInfo fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ErrorInfo(
          title: 'Connection Timeout',
          message: 'The server took too long to respond. Please try again',
          type: AppErrorType.network,
        );

      case DioExceptionType.connectionError:
        return const ErrorInfo(
          title: 'No Internet Connection',
          message: 'Please check your Wi-Fi or mobile data and try again',
          type: AppErrorType.network,
        );

      case DioExceptionType.badCertificate:
        return const ErrorInfo(
          title: 'Security Error',
          message: 'A security issue was detected. Please contact support',
          type: AppErrorType.server,
        );

      case DioExceptionType.cancel:
        return const ErrorInfo(
          title: 'Request Cancelled',
          message: 'The request was cancelled. Please try again',
          type: AppErrorType.general,
        );

      case DioExceptionType.badResponse:
        return fromStatusCode(error.response?.statusCode);

      case DioExceptionType.unknown:
        if (error.error != null &&
            error.error.toString().contains('SocketException')) {
          return const ErrorInfo(
            title: 'No Internet Connection',
            message: 'Please check your Wi-Fi or mobile data and try again',
            type: AppErrorType.network,
          );
        }
        return const ErrorInfo(
          title: 'Oops! Something went wrong',
          message: 'An unexpected error occurred. Please try again',
          type: AppErrorType.general,
        );
    }
  }

  // ───────────────────────── HTTP Status Code ─────────────────────

  /// Map an HTTP [statusCode] to a user-friendly [ErrorInfo].
  static ErrorInfo fromStatusCode(int? statusCode) {
    if (statusCode == null) {
      return const ErrorInfo(
        title: 'Oops! Something went wrong',
        message: 'An unexpected error occurred. Please try again',
        type: AppErrorType.general,
      );
    }

    if (statusCode == 401 || statusCode == 403) {
      return const ErrorInfo(
        title: 'Access Denied',
        message: 'You don\'t have permission to access this resource',
        type: AppErrorType.unauthorized,
      );
    }

    if (statusCode == 404) {
      return const ErrorInfo(
        title: 'Not Found',
        message: 'The requested data could not be found',
        type: AppErrorType.notFound,
      );
    }

    if (statusCode >= 500) {
      return const ErrorInfo(
        title: 'Server Error',
        message: 'Our servers are having issues. Please try again later',
        type: AppErrorType.server,
      );
    }

    return const ErrorInfo(
      title: 'Oops! Something went wrong',
      message: 'An unexpected error occurred. Please try again',
      type: AppErrorType.general,
    );
  }

  // ───────────────────────── Plain String ─────────────────────────

  /// Parse a plain [error] string (for non-Dio errors like type mismatches).
  static ErrorInfo fromErrorString(String error) {
    final lowerError = error.toLowerCase();

    // ── Type / parsing errors ──
    if (lowerError.contains('type') &&
        lowerError.contains('is not a subtype')) {
      return const ErrorInfo(
        title: 'Data Error',
        message: 'There was an issue processing the data. Please try again',
        type: AppErrorType.server,
      );
    }

    // ── Not found ──
    if (lowerError.contains('not found')) {
      return const ErrorInfo(
        title: 'Not Found',
        message: 'The requested data could not be found',
        type: AppErrorType.notFound,
      );
    }

    // ── General fallback — show the actual message ──
    return ErrorInfo(
      title: 'Oops! Something went wrong',
      message: error.length > 120 ? '${error.substring(0, 120)}...' : error,
      type: AppErrorType.general,
    );
  }
}
