import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/tracking_model.dart';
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

  /// Get tracking entries for an order
  Future<List<TrackingEntry>> getOrderTracking(int orderId) async {
    try {
      final endpoint = '${ApiConstants.getOrderById}/$orderId/tracking';
      final response = await apiService.get(endpoint);

      // response.data may be a JSON object with trackings or a list directly
      final data = response.data;
      if (data is Map<String, dynamic>) {
        final trackings =
            (data['trackings'] as List<dynamic>?)
                ?.map((e) => TrackingEntry.fromJson(e))
                .toList() ??
            [];
        return trackings;
      }

      if (data is List<dynamic>) {
        return data
            .map((e) => TrackingEntry.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      return [];
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch order tracking',
      );
    }
  }
}
