class ReportSummaryModel {
  final int productionLineId;
  final int totalProducts;
  final int defectiveProductsCount;
  final int nonDefectiveProductsCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<DefectiveProduct> defectiveProducts;

  ReportSummaryModel({
    required this.productionLineId,
    required this.totalProducts,
    required this.defectiveProductsCount,
    required this.nonDefectiveProductsCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.defectiveProducts,
  });

  factory ReportSummaryModel.fromJson(Map<String, dynamic> json) {
    return ReportSummaryModel(
      productionLineId: json['productionLineId'] ?? 0,
      totalProducts: json['totalProducts'] ?? 0,
      defectiveProductsCount: json['defectiveProductsCount'] ?? 0,
      nonDefectiveProductsCount: json['nonDefectiveProductsCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 1,
      pageSize: json['pageSize'] ?? 10,
      totalPages: json['totalPages'] ?? 1,
      defectiveProducts: (json['defectiveProducts'] as List? ?? [])
          .map((item) => DefectiveProduct.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productionLineId': productionLineId,
      'totalProducts': totalProducts,
      'defectiveProductsCount': defectiveProductsCount,
      'nonDefectiveProductsCount': nonDefectiveProductsCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalPages': totalPages,
      'defectiveProducts': defectiveProducts.map((e) => e.toJson()).toList(),
    };
  }

  double get defectRate {
    if (totalProducts <= 0) return 0.0;
    final rate = defectiveProductsCount / totalProducts;
    return rate.clamp(0.0, 1.0); // Ensure rate is between 0.0 and 1.0
  }

  double get successRate {
    if (totalProducts <= 0) return 0.0;
    final rate = nonDefectiveProductsCount / totalProducts;
    return rate.clamp(0.0, 1.0); // Ensure rate is between 0.0 and 1.0
  }
}

class DefectiveProduct {
  final String id;
  final String detectedAt;

  DefectiveProduct({required this.id, required this.detectedAt});

  factory DefectiveProduct.fromJson(Map<String, dynamic> json) {
    return DefectiveProduct(
      id: json['id']?.toString() ?? '',
      detectedAt: json['detectedAt']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'detectedAt': detectedAt};
  }
}
