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

  double get defectRate => totalProducts > 0 
      ? defectiveProductsCount / totalProducts 
      : 0.0;

  double get successRate => totalProducts > 0 
      ? nonDefectiveProductsCount / totalProducts 
      : 0.0;
}

class DefectiveProduct {
  final String id;
  final String detectedAt;

  DefectiveProduct({
    required this.id,
    required this.detectedAt,
  });

  factory DefectiveProduct.fromJson(Map<String, dynamic> json) {
    return DefectiveProduct(
      id: json['id'] ?? '',
      detectedAt: json['detectedAt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'detectedAt': detectedAt,
    };
  }
}