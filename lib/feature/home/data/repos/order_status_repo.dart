import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/feature/home/data/models/statuses/order_status_model.dart';
import 'package:dio/dio.dart';

class OrderStatusRepo {
  final ApiService apiService;

  OrderStatusRepo(this.apiService);

  /// Get all order statuses
  Future<OrderStatusResponse> getAllStatuses() async {
    try {
      final response = await apiService.get(ApiConstants.getOrderStatuses);
      return OrderStatusResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch order statuses',
      );
    }
  }
}
