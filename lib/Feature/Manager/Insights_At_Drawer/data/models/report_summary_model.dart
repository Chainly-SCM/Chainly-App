import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_model.dart';

class ReportSummaryModel {
  final int productionLineId;
  final int totalProducts;
  final int defectiveProductsCount;
  final int nonDefectiveProductsCount;
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Report> reports;
  final List<DefectiveProduct> defectiveProducts;

  ReportSummaryModel({
    required this.productionLineId,
    required this.totalProducts,
    required this.defectiveProductsCount,
    required this.nonDefectiveProductsCount,
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.reports,
    required this.defectiveProducts,
  });

  factory ReportSummaryModel.fromJson(Map<String, dynamic> json) {
    final summaryJson = (json['summary'] is Map<String, dynamic>)
        ? json['summary'] as Map<String, dynamic>
        : json;

    final items = (json['items'] as List?) ?? [];
    final reports = items
        .whereType<Map<String, dynamic>>()
        .map(Report.fromJson)
        .toList();

    final derivedDefectiveProducts = reports
        .where((report) => report.defectiveProducts > 0)
        .map(
          (report) => DefectiveProduct(
            id: report.reportId.toString(),
            detectedAt: report.startedAt,
          ),
        )
        .toList();

    final explicitDefectiveProducts = (json['defectiveProducts'] as List? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(DefectiveProduct.fromJson)
        .toList();

    final defectiveCount =
        (summaryJson['defectiveProducts'] as num?)?.toInt() ??
        (summaryJson['defectiveProductsCount'] as num?)?.toInt() ??
        0;

    final goodCount =
        (summaryJson['goodProducts'] as num?)?.toInt() ??
        (summaryJson['nonDefectiveProductsCount'] as num?)?.toInt() ??
        0;

    final totalProducts =
        (summaryJson['totalProducts'] as num?)?.toInt() ??
        (defectiveCount + goodCount);

    return ReportSummaryModel(
      productionLineId: (json['productionLineId'] as num?)?.toInt() ?? 0,
      totalProducts: totalProducts,
      defectiveProductsCount: defectiveCount,
      nonDefectiveProductsCount: goodCount,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? reports.length,
      pageNumber: (json['pageNumber'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 10,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 1,
      reports: reports,
      defectiveProducts: explicitDefectiveProducts.isNotEmpty
          ? explicitDefectiveProducts
          : derivedDefectiveProducts,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productionLineId': productionLineId,
      'totalProducts': totalProducts,
      'defectiveProductsCount': defectiveProductsCount,
      'nonDefectiveProductsCount': nonDefectiveProductsCount,
      'totalCount': totalCount,
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'totalPages': totalPages,
      'items': reports
          .map(
            (e) => {
              'reportId': e.reportId,
              'videoName': e.videoName,
              'productionLineId': e.productionLineId,
              'productionLineName': e.productionLineName,
              'startedAt': e.startedAt,
              'goodProducts': e.goodProducts,
              'defectiveProducts': e.defectiveProducts,
              'totalProducts': e.totalProducts,
            },
          )
          .toList(),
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
