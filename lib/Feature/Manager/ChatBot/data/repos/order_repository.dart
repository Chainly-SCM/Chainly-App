// repos/report_summary_repo.dart
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_error.dart';
import 'package:chainly/core/networking/api_exceptions.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';

class OrderRepository {
  final ApiService apiService;

  OrderRepository(this.apiService);

  Future<String> trackOrderByCode(String orderCode) async {
    try {
      final response = await apiService.get(
        ApiConstants.chatbotTrackOrder.replaceFirst(':code', orderCode),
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
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
