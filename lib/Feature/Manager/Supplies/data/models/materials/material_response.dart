import 'package:chainly/Feature/Manager/Supplies/data/models/materials/material_item.dart';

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
    return MaterialsResponse(
      totalCount: json['totalCount'] as int,
      pageNumber: json['pageNumber'] as int,
      pageSize: json['pageSize'] as int,
      totalPages: json['totalPages'] as int,
      items: (json['items'] as List)
          .map((e) => MaterialItem.fromJson(e))
          .toList(),
    );
  }
}
