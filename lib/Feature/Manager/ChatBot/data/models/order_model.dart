@Deprecated('Use OrderTrackingModel instead')
class OrderModel {
  final String id;
  final String status;

  OrderModel({required this.id, required this.status});

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(id: json['id'] ?? '', status: json['status'] ?? '');
  }
}
