/// Represents an API error with a user-friendly [message] and optional [statusCode].
class ApiError implements Exception {
  final String message;
  final int? statusCode;

  ApiError({required this.message, this.statusCode});

  @override
  String toString() => message;
}
