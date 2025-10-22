import 'package:equatable/equatable.dart';

class Supplier extends Equatable {
  final int id;
  final String name;
  final String
  distance; // keep as string because API returns formatted distance like "59.82 Km"

  const Supplier({
    required this.id,
    required this.name,
    required this.distance,
  });

  factory Supplier.fromJson(Map<String, dynamic> json) {
    return Supplier(
      id: json['id'] is int
          ? json['id'] as int
          : int.parse(json['id'].toString()),
      name: json['name'] as String? ?? '',
      distance:
          json['distance'] as String? ?? json['distance']?.toString() ?? '',
    );
  }

  @override
  List<Object?> get props => [id, name, distance];
}
