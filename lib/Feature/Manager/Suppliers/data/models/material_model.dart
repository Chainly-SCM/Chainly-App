class MaterialItem {
  final int id;
  final String name;
  final String? carbonFootprint;

  MaterialItem({required this.id, required this.name, this.carbonFootprint});

  factory MaterialItem.fromJson(Map<String, dynamic> json) {
    return MaterialItem(
      id: json['id'] is int
          ? json['id'] as int
          : int.parse(json['id'].toString()),
      name: json['name'] as String? ?? '',
      carbonFootprint: json['carbonFootprint']?.toString(),
    );
  }
}

class MaterialsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<MaterialItem> items;

  MaterialsResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory MaterialsResponse.fromJson(Map<String, dynamic> json) {
    final itemsJson = (json['items'] as List<dynamic>?) ?? [];
    final items = itemsJson
        .map((e) => MaterialItem.fromJson(e as Map<String, dynamic>))
        .toList();

    return MaterialsResponse(
      totalCount: json['totalCount'] as int? ?? 0,
      pageNumber: json['pageNumber'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? items.length,
      totalPages: json['totalPages'] as int? ?? 1,
      items: items,
    );
  }
}
