class OrderTrackingModel {
  final String message;

  OrderTrackingModel({required this.message});

  // Factory for direct string response from API
  factory OrderTrackingModel.fromString(String response) {
    return OrderTrackingModel(message: response);
  }

  // // Factory for JSON response (if needed in future)
  // factory OrderTrackingModel.fromJson(Map<String, dynamic> json) {
  //   return OrderTrackingModel(message: json['message'] ?? '');
  // }

  Map<String, dynamic> toJson() {
    return {'message': message};
  }

  @override
  String toString() {
    return message;
  }
}
