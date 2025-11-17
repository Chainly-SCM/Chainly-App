import 'package:equatable/equatable.dart';

class SupplierDetail extends Equatable {
  final int id;
  final String name;
  final double? latitude;
  final double? longitude;
  final String facilityType;
  final String sector;
  final String distance;

  const SupplierDetail({
    required this.id,
    required this.name,
    this.latitude,
    this.longitude,
    required this.facilityType,
    required this.sector,
    required this.distance,
  });

  factory SupplierDetail.fromJson(Map<String, dynamic> json) {
    double? parseDouble(dynamic v) {
      if (v == null) return null;
      if (v is double) return v;
      if (v is int) return v.toDouble();
      try {
        return double.parse(v.toString());
      } catch (_) {
        return null;
      }
    }

    return SupplierDetail(
      id: json['id'] is int
          ? json['id'] as int
          : int.parse(json['id'].toString()),
      name: json['name'] as String? ?? '',
      latitude: parseDouble(json['latitude']),
      longitude: parseDouble(json['longitude']),
      facilityType: json['facilityType'] as String? ?? '',
      sector: json['sector'] as String? ?? '',
      distance:
          json['distance'] as String? ?? json['distance']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    latitude,
    longitude,
    facilityType,
    sector,
    distance,
  ];
}
