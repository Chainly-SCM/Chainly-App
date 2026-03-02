import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import '../../data/models/tracking_model.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:dio/dio.dart';

class OrderTrackingRepository {
  final ApiService apiService;

  OrderTrackingRepository(this.apiService);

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
