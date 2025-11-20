import 'package:chainly/Feature/Manager/Orders/data/models/tracking_model.dart';

class OrdersResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<OrderItem> items;

  OrdersResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory OrdersResponse.fromJson(Map<String, dynamic> json) {
    return OrdersResponse(
      totalCount: json['totalCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 0,
      pageSize: json['pageSize'] ?? 0,
      totalPages: json['totalPages'] ?? 0,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => OrderItem.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCount': totalCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalPages': totalPages,
      'items': items.map((e) => e.toJson()).toList(),
    };
  }
}

class OrderItem {
  final int id;
  final int orderId;
  final String code;
  final String lastStatus;
  final List<TrackingEntry> trackings;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.code,
    required this.lastStatus,
    this.trackings = const [],
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'] ?? 0,
      orderId: json['orderId'] ?? 0,
      code: json['code'] ?? '',
      lastStatus: json['lastStatus'] ?? '',
      trackings:
          (json['trackings'] as List<dynamic>?)
              ?.map((e) => TrackingEntry.fromJson(e))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderId': orderId,
      'code': code,
      'lastStatus': lastStatus,
      'trackings': trackings.map((e) => e.toJson()).toList(),
    };
  }
}
