
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/orders/data/models/order_reponse_model.dart';
import 'package:dio/dio.dart';

class OrdersRepository {
  final ApiService apiService;

  OrdersRepository(this.apiService);

  /// Get all orders
  Future<OrdersResponse> getAllOrders() async {
    try {
      final response = await apiService.get(ApiConstants.getAllOrders);
      return OrdersResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to fetch orders');
    }
  }
}