class MaterialItem {
  final int id;
  final String name;
  final String carbonFootprint;

  MaterialItem({
    required this.id,
    required this.name,
    required this.carbonFootprint,
  });

  factory MaterialItem.fromJson(Map<String, dynamic> json) {
    return MaterialItem(
      id: json['id'] as int,
      name: json['name'] as String,
      carbonFootprint: json['carbonFootprint'] as String,
    );
  }
}
