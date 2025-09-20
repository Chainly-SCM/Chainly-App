class CreateOrderTrackingRequest {
  final int orderId;
  final double latitude;
  final double longitude;
  final int status;
  final String notes;

  CreateOrderTrackingRequest({
    required this.orderId,
    required this.latitude,
    required this.longitude,
    required this.status,
    required this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      "orderId": orderId,
      "latitude": latitude,
      "longitude": longitude,
      "status": status,
      "notes": notes,
    };
  }
}
