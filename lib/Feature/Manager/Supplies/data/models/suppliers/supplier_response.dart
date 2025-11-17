import 'package:chainly/Feature/Manager/Supplies/data/models/suppliers/supplier_item.dart';

class SuppliersResponse {
  final int pageNumber;
  final int totalPages;
  final List<SupplierItem> suppliers;
  final String name;
  final String carbonFootprint;

  SuppliersResponse({
    required this.pageNumber,
    required this.totalPages,
    required this.suppliers,
    required this.name,
    required this.carbonFootprint,
  });

  factory SuppliersResponse.fromJson(Map<String, dynamic> json) {
    if (json.isEmpty) {
      // Return a default empty response if input is invalid
      return SuppliersResponse(
        pageNumber: 1,
        totalPages: 1,
        name: '',
        carbonFootprint: '',
        suppliers: [],
      );
    }
    final item = json['item'] ?? {};
    final suppliersJson = item['suppliers'] as List? ?? [];
    return SuppliersResponse(
      pageNumber: json['pageNumber'] ?? 1,
      totalPages: json['totalPages'] ?? 1,
      name: item['name'] ?? '',
      carbonFootprint: item['carbonFootprint'] ?? '',
      suppliers: suppliersJson.map((e) => SupplierItem.fromJson(e)).toList(),
    );
  }
}
