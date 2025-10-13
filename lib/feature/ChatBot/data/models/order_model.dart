@Deprecated('Use OrderTrackingModel instead')
class OrderModel {
  final int id;
  final String status;

  OrderModel({required this.id, required this.status});

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(id: json['id'] ?? 0, status: json['status'] ?? '');
  }
}
