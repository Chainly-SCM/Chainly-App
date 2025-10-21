import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/orders/data/models/order_reponse_model.dart';
import 'package:dio/dio.dart';

class OrdersRepository {
  final ApiService apiService;

  OrdersRepository(this.apiService);

  /// Get all orders
  /// Optional `search` to filter by order code or id, and `status` to filter by order status.
  Future<OrdersResponse> getAllOrders({
    int page = 1,
    int pageSize = 10,
    String? search,
    String? status,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {
        'pageNumber': page,
        'pageSize': pageSize,
      };

      if (search != null && search.isNotEmpty) {
        queryParameters['search'] = search;
      }

      if (status != null && status.isNotEmpty) {
        queryParameters['status'] = status;
      }

      final response = await apiService.get(
        ApiConstants.getAllOrders,
        queryParameters: queryParameters,
      );

      return OrdersResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to fetch orders');
    }
  }
}
