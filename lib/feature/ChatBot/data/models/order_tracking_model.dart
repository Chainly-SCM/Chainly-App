class OrderTrackingModel {
  final int id;
  final String status;
  final String? location;
  final String? estimatedDelivery;
  final String? lastUpdated;
  final String? trackingNumber;
  final String? shippingPartner;

  OrderTrackingModel({
    required this.id,
    required this.status,
    this.location,
    this.estimatedDelivery,
    this.lastUpdated,
    this.trackingNumber,
    this.shippingPartner,
  });

  factory OrderTrackingModel.fromJson(Map<String, dynamic> json) {
    return OrderTrackingModel(
      id: _parseToInt(json['id']) ?? 0,
      status: _parseToString(json['status']) ?? 'Unknown',
      location: _parseToString(json['location']),
      estimatedDelivery: _parseToString(json['estimatedDelivery']),
      lastUpdated: _parseToString(json['lastUpdated']),
      trackingNumber: _parseToString(json['trackingNumber']),
      shippingPartner: _parseToString(json['shippingPartner']),
    );
  }

  /// Safely parses value to int
  static int? _parseToInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    if (value is double) return value.toInt();
    return null;
  }

  /// Safely parses value to string
  static String? _parseToString(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    return value.toString();
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'location': location,
      'estimatedDelivery': estimatedDelivery,
      'lastUpdated': lastUpdated,
      'trackingNumber': trackingNumber,
      'shippingPartner': shippingPartner,
    };
  }

  // Helper method to generate user-friendly message
  String toDisplayMessage({bool isDemoMode = false}) {
    final buffer = StringBuffer();
    buffer.writeln('📦 Order #$id found!');
    buffer.writeln('Status: $status');

    if (location != null) {
      buffer.writeln('📍 Current location: $location');
    }

    if (estimatedDelivery != null) {
      buffer.writeln('🚚 Estimated delivery: $estimatedDelivery');
    }

    if (lastUpdated != null) {
      buffer.writeln('🕒 Last updated: $lastUpdated');
    }

    if (shippingPartner != null) {
      buffer.writeln('📋 Shipping partner: $shippingPartner');
    }

    if (trackingNumber != null) {
      buffer.writeln('🔢 Tracking: $trackingNumber');
    }

    if (isDemoMode) {
      buffer.writeln();
      buffer.writeln(
        'ℹ️ Note: This is simulated tracking data as the order tracking API endpoint is currently unavailable.',
      );
    }

    return buffer.toString().trim();
  }
}
