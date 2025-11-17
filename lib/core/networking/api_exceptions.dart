import 'package:chainly/Core/networking/api_error.dart';
import 'package:dio/dio.dart';

class ApiExceptions {
  static ApiError handleError(
    DioException error, {
    String defaultMessage = 'An unexpected error occurred. Please try again.',
  }) {
    final statusCode = error.response?.statusCode;
    final data = error.response?.data;

    if (statusCode != null) {
      if (data is Map<String, dynamic> && data['message'] != null) {
        return ApiError(message: data['message'], statusCode: statusCode);
      }
    }

    if (statusCode == 302) {
      throw ApiError(message: 'This Email Already Taken');
    }
    if (statusCode == 401) {
      throw ApiError(message: 'Invalid email or password');
    }

    print(statusCode);
    print(data);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiError(
          message: "Connection timeout. Please check your internet connection",
        );
      case DioExceptionType.sendTimeout:
        return ApiError(message: "Request timeout. Please try again");
      case DioExceptionType.receiveTimeout:
        return ApiError(message: "Response timeout. Please try again");
      default:
        return ApiError(
          message: "An unexpected error occurred. Please try again",
        );
    }
  }
}














// if(statusCode == 302) {
//   return ApiError(message: 'The Email is Already Taken');
// }

// print('Error response: ${error.response?.data}');
// print('Status code: $statusCode');
