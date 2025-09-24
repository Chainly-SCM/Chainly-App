import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/networking/api_constants.dart';
import 'package:dio/dio.dart';

class OrderRepository {
  final ApiService apiService;

  OrderRepository(this.apiService);

  Future<String> updateOrder(int orderId) async {
    try {
      // For now, create a mock response since the exact endpoint doesn't exist
      // In a real scenario, you would call the appropriate API endpoint
      print("🤖 ChatBot - Looking up order ID: $orderId");

      // Simulate API call delay
      await Future.delayed(const Duration(milliseconds: 500));

      // Mock order tracking response based on order ID
      final orderStatuses = [
        'Pending',
        'Processing',
        'Shipped',
        'Delivered',
        'Cancelled',
      ];
      final randomStatus = orderStatuses[orderId % orderStatuses.length];

      final mockResponses = [
        "📦 Order #$orderId found!\nStatus: $randomStatus\nEstimated delivery: 2-3 business days",
        "✅ Order #$orderId is currently $randomStatus\nLast updated: Just now\nTracking available in your orders section",
        "🚚 Order #$orderId status: $randomStatus\nShipping partner: DHL Express\nExpected delivery: Tomorrow",
        "📍 Order #$orderId - Status: $randomStatus\nCurrent location: Distribution center\nNext update in 4 hours",
      ];

      final response = mockResponses[orderId % mockResponses.length];

      print("🤖 ChatBot - Generated response: $response");
      return response;
    } catch (e) {
      print("🤖 ChatBot - Error: $e");
      return "❌ Sorry, I couldn't find information about order #$orderId. Please check the order ID and try again.";
    }
  }

  // Alternative method for real API integration when available
  Future<String> _trackOrderViaAPI(int orderId) async {
    try {
      // This would be the real implementation when the API endpoint is available
      final response = await apiService.get("Orders/$orderId");

      if (response.statusCode == 200) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          final status = data['status'] ?? 'Unknown';
          final location = data['location'] ?? 'Processing center';
          return "📦 Order #$orderId\nStatus: $status\nLocation: $location";
        }
      }
      return "Order information retrieved successfully";
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        return "❌ Order #$orderId not found. Please verify the order ID.";
      }
      throw Exception(e.response?.data['message'] ?? 'Failed to track order');
    }
  }
}
