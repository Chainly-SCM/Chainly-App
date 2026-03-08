class ProductLine {
  final int id;
  final String lineName;
  final String description;

  ProductLine({
    required this.id,
    required this.lineName,
    required this.description,
  });

  factory ProductLine.fromJson(Map<String, dynamic> json) {
    return ProductLine(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      lineName: json['lineName']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'lineName': lineName, 'description': description};
  }
}

// Response model for getting all production lines
class ProductLineResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<ProductLine> items;

  ProductLineResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory ProductLineResponse.fromJson(Map<String, dynamic> json) {
    // Helper to safely parse int from dynamic value
    int safeInt(dynamic value, int defaultValue) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? defaultValue;
      return defaultValue;
    }

    return ProductLineResponse(
      totalCount: safeInt(json['totalCount'], 0),
      pageNumber: safeInt(json['pageNumber'], 1),
      pageSize: safeInt(json['pageSize'], 10),
      totalPages: safeInt(json['totalPages'], 1),
      items: (json['items'] as List<dynamic>?)
              ?.map((item) => ProductLine.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }
}

// Request model for creating a production line
class CreateProductLineRequest {
  final String lineName;
  final String description;

  CreateProductLineRequest({required this.lineName, required this.description});

  Map<String, dynamic> toJson() {
    return {'lineName': lineName, 'description': description};
  }
}
