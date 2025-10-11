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
        ApiConstants.chatbotTrackOrder.replaceFirst(':code', orderCode.toString()),
      );
      return response.data['message'];
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to track order',
      );
    }
  }
}

