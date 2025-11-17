// package:chainly/feature/scanner/data/models/create_order_tracking_response.dart
class CreateOrderTrackingResponse {
  final String message;

  CreateOrderTrackingResponse({required this.message});

  factory CreateOrderTrackingResponse.fromJson(Map<String, dynamic> json) {
    // API returned plain text or { "message": "..." }
    if (json.containsKey('message')) {
      return CreateOrderTrackingResponse(message: json['message'] as String);
    } else {
      return CreateOrderTrackingResponse(message: json.toString());
    }
  }
}
