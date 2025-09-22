import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';
import '../models/order_model.dart';

class OrderRepository {
  final ApiService apiService;

  OrderRepository(this.apiService);

  Future<void> updateOrder(int orderId) async {
    try {
      final response = await apiService.get(
        "${ApiConstants.apiBaseUrl}/Orders/$orderId/update",
      );

      print('📦 API response (${response.statusCode}): ${response.data}');

      if (response.statusCode != 200) {
        print('⚠️ Unexpected status code: ${response.statusCode}');
      }

    } catch (e) {
      print('❌ API error: $e');
    }
  }
}
