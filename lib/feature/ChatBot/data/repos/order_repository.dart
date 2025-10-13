// repos/report_summary_repo.dart
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';

class OrderRepository {
  final ApiService apiService;

  OrderRepository(this.apiService);

  Future<String> trackOrderByCode(int orderCode) async {
    try {
      final response = await apiService.get(
        ApiConstants.chatbotTrackOrder.replaceFirst(
          ':code',
          orderCode.toString(),
        ),
      );

      // Handle both string and JSON responses
      if (response.data is String) {
        return response.data;
      } else if (response.data is Map<String, dynamic>) {
        return response.data['message'] ?? 'No message available';
      } else {
        return response.data?.toString() ?? 'No response available';
      }
    } on DioException catch (e) {
      String errorMessage;
      if (e.response?.data is String) {
        errorMessage = e.response?.data ?? 'Failed to track order';
      } else if (e.response?.data is Map<String, dynamic>) {
        errorMessage = e.response?.data['message'] ?? 'Failed to track order';
      } else {
        errorMessage = 'Failed to track order';
      }
      throw Exception(errorMessage);
    }
  }
}
