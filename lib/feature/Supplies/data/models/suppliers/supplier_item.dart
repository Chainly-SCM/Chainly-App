

class SupplierItem {
  final int id;
  final String name;
  final String carbonFootprint;

  SupplierItem({
    required this.id,
    required this.name,
    required this.carbonFootprint,
  });

  factory SupplierItem.fromJson(Map<String, dynamic> json) {
    return SupplierItem(
      id: json['id'] as int,
      name: json['name'] as String,
      carbonFootprint: json['carbonFootprint'] as String,
    );
  }
}