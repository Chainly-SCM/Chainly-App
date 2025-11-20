class InsightsModel {
  final int deliveredOrders;
  final int pendingOrders;
  final int cancelledOrders;
  final int totalPlacedOrders;

  InsightsModel({
    required this.deliveredOrders,
    required this.pendingOrders,
    required this.cancelledOrders,
    required this.totalPlacedOrders,
  });

  factory InsightsModel.fromJson(Map<String, dynamic> json) {
    return InsightsModel(
      deliveredOrders: json['deliveredOrders'] ?? 0,
      pendingOrders: json['pendingOrders'] ?? 0,
      cancelledOrders: json['cancelledOrders'] ?? 0,
      totalPlacedOrders: json['totalPlacedOrders'] ?? 0,
    );
  }
}
