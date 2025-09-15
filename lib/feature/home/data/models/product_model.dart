class ProductsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<ProductModel> items;

  ProductsResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      totalCount: json['totalCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 1,
      pageSize: json['pageSize'] ?? 10,
      totalPages: json['totalPages'] ?? 0,
      items: (json['items'] as List)
          .map((item) => ProductModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'totalCount': totalCount,
        'pageNumber': pageNumber,
        'pageSize': pageSize,
        'totalPages': totalPages,
        'items': items.map((item) => item.toJson()).toList(),
      };
}
//==================product model============//
class ProductModel {
  final int id;
  final String name;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    required this.stock,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      stock: json['stock'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'stock': stock,
      };
}