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
              ?.map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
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
  final String? companyName; // <-- added optional field

  OrderItem({
    required this.id,
    required this.orderId,
    required this.code,
    required this.lastStatus,
    this.trackings = const [],
    this.companyName,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    // try multiple possible keys for company name for robustness
    String? company;
    if (json.containsKey('companyName')) {
      company = json['companyName'] as String?;
    } else if (json.containsKey('company_name')) {
      company = json['company_name'] as String?;
    } else if (json.containsKey('customerName')) {
      company = json['customerName'] as String?;
    } else if (json.containsKey('customer_name')) {
      company = json['customer_name'] as String?;
    } else if (json.containsKey('company')) {
      final v = json['company'];
      if (v is String) {
        company = v;
      } else if (v is Map && v['name'] != null)
        company = v['name'] as String?;
    } else {
      company = null;
    }

    return OrderItem(
      id: json['id'] ?? 0,
      orderId: json['orderId'] ?? json['id'] ?? 0,
      code: json['code'] ?? '',
      lastStatus: json['lastStatus'] ?? '',
      trackings:
          (json['trackings'] as List<dynamic>?)
              ?.map((e) => TrackingEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      companyName: company,
    );
  }
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> map = {
      'id': id,
      'orderId': orderId,
      'code': code,
      'lastStatus': lastStatus,
      'trackings': trackings.map((e) => e.toJson()).toList(),
    };

    if (companyName != null) {
      map['companyName'] = companyName;
    }

    return map;
  }
}
