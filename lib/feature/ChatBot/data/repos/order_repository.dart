import 'package:chainly/core/networking/api_service.dart';

class OrderRepository {
  final ApiService apiService;

  OrderRepository(this.apiService);
  Future<String> updateOrder(int orderId) async {
    try {
      final response = await apiService.get("/Orders/$orderId/update");

      print("Response data: ${response.data}");
      print("Response type: ${response.data.runtimeType}");

      if (response.statusCode == 200) {
        final data = response.data;
        String? message;
        if (data is Map<String, dynamic>) {
          message = data["message"]?.toString();
        } else if (data is String) {
          message = data.trim();
        } else if (data != null) {
          message = data.toString().trim();
        }
        if (message == null || message.isEmpty) {
          return "✅ Order updated successfully";
        }
        return message;
      } else {
        return "⚠️ Unexpected status code: ${response.statusCode}";
      }
    } catch (e) {
      return "❌ API error: $e";
    }
  }
}
