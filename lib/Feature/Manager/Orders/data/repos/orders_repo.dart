import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/tracking_model.dart';
import 'package:chainly/Core/utils/enums.dart';
import 'package:dio/dio.dart';

class OrdersRepository {
  final ApiService apiService;

  OrdersRepository(this.apiService);

  /// Get all orders
  /// Optional `search` to filter by order code or id, and `status` to filter by order status.
  Future<OrdersResponse> getAllOrders({
    required UserRole userRole,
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

      final endpoint = userRole == UserRole.customer
          ? ApiConstants.getCustomerOrders
          : ApiConstants.getAllOrders;

      final response = await apiService.get(
        endpoint,
        queryParameters: queryParameters,
      );

      if (response.data is List) {
        var allItems = (response.data as List)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList();

        // Client-side filtering by search
        if (search != null && search.isNotEmpty) {
          allItems = allItems.where((item) {
            final searchLower = search.toLowerCase();
            return item.code.toLowerCase().contains(searchLower) ||
                item.orderId.toString().contains(searchLower) ||
                (item.companyName?.toLowerCase().contains(searchLower) ??
                    false);
          }).toList();
        }

        // Client-side filtering by status
        if (status != null && status.isNotEmpty) {
          allItems = allItems.where((item) {
            return item.lastStatus.toLowerCase() == status.toLowerCase();
          }).toList();
        }

        // Client-side pagination
        final totalCount = allItems.length;
        final totalPages = (totalCount / pageSize).ceil();
        final startIndex = (page - 1) * pageSize;
        final endIndex = (startIndex + pageSize).clamp(0, totalCount);

        final paginatedItems = startIndex < totalCount
            ? allItems.sublist(startIndex, endIndex)
            : <OrderItem>[];

        return OrdersResponse(
          totalCount: totalCount,
          pageNumber: page,
          pageSize: pageSize,
          totalPages: totalPages > 0 ? totalPages : 1,
          items: paginatedItems,
        );
      } else {
        final originalResponse = OrdersResponse.fromJson(response.data);
        var items = originalResponse.items;

        // Client-side filtering by status for paginated response
        if (status != null && status.isNotEmpty) {
          items = items.where((item) {
            return item.lastStatus.toLowerCase() == status.toLowerCase();
          }).toList();
        }

        // Return new response with filtered items
        return OrdersResponse(
          totalCount: originalResponse.totalCount,
          pageNumber: originalResponse.pageNumber,
          pageSize: originalResponse.pageSize,
          totalPages: originalResponse.totalPages,
          items: items,
        );
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to fetch orders');
    }
  }

  /// Get tracking entries for an order
  Future<List<TrackingEntry>> getOrderTracking(
    int orderId, {
    required UserRole userRole,
  }) async {
    try {
      final endpoint = userRole == UserRole.customer
          ? ApiConstants.getCustomerOrderTracking.replaceAll(
              '{orderId}',
              orderId.toString(),
            )
          : '${ApiConstants.getOrderById}/$orderId/tracking';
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
