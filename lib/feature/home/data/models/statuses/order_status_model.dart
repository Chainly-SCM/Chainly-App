class OrderStatus {
  final int id;
  final String name;

  OrderStatus({
    required this.id,
    required this.name,
  });

  factory OrderStatus.fromJson(Map<String, dynamic> json) {
    return OrderStatus(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class OrderStatusResponse {
  final List<OrderStatus> items;

  OrderStatusResponse({required this.items});

  factory OrderStatusResponse.fromJson(Map<String, dynamic> json) {
    return OrderStatusResponse(
      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => OrderStatus.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}
