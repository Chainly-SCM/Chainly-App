// package:chainly/feature/scanner/data/orders_repository.dart
import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/order_status_model.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/create_order_tracking_request.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/create_order_tracking_response.dart';
import 'package:dio/dio.dart';

class ScannerRepository {
  final ApiService apiService;

  ScannerRepository(this.apiService);

  Future<List<OrderStatus>> getStatuses() async {
    try {
      final response = await apiService.get(ApiConstants.getStatusOfScanner);
      final List<dynamic> data = response.data as List<dynamic>;
      return data
          .map((e) => OrderStatus.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch statuses',
      );
    }
  }

  Future<CreateOrderTrackingResponse> createOrderTracking(
    CreateOrderTrackingRequest request,
  ) async {
    try {
      final response = await apiService.post(
        ApiConstants.postScanner,
        data: request.toJson(),
      );
      // If API returns plain text, response.data might not be map — handle both
      if (response.data is String) {
        return CreateOrderTrackingResponse(message: response.data as String);
      } else {
        return CreateOrderTrackingResponse.fromJson(
          response.data as Map<String, dynamic>,
        );
      }
    } on DioException catch (e) {
      final msg = e.response?.data is Map && e.response?.data['message'] != null
          ? e.response?.data['message']
          : e.response?.data?.toString() ?? 'Failed to create tracking';
      throw Exception(msg);
    }
  }
}
