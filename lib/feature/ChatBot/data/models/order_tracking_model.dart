
class OrderTrackingModel {
  final String message;
  OrderTrackingModel({required this.message});
  factory OrderTrackingModel.fromJson(Map<String, dynamic> json) {
    return OrderTrackingModel(message: json['message']);
  }
}

