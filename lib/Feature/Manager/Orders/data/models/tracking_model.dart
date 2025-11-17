class TrackingEntry {
  final int id;
  final String status;
  final String notes;
  final String location;
  final double? longitude;
  final double? latitude;
  final String timestamp;
  final Map<String, dynamic>? updatedBy;

  TrackingEntry({
    required this.id,
    required this.status,
    required this.notes,
    required this.location,
    this.longitude,
    this.latitude,
    required this.timestamp,
    this.updatedBy,
  });

  factory TrackingEntry.fromJson(Map<String, dynamic> json) {
    return TrackingEntry(
      id: json['id'] ?? 0,
      status: json['status'] ?? '',
      notes: json['notes'] ?? '',
      location: json['location'] ?? '',
      longitude: (json['longitude'] is num)
          ? (json['longitude'] as num).toDouble()
          : null,
      latitude: (json['latitude'] is num)
          ? (json['latitude'] as num).toDouble()
          : null,
      timestamp: json['timestamp'] ?? '',
      updatedBy: json['updatedBy'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status,
      'notes': notes,
      'location': location,
      'longitude': longitude,
      'latitude': latitude,
      'timestamp': timestamp,
      'updatedBy': updatedBy,
    };
  }
}
