import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';

class Report {
  final int reportId;
  final String videoName;
  final int totalProducts;
  final int defectiveCount;
  final int nonDefectiveCount;
  final String reportDate;
  final ProductLine productionLine;

  Report({
    required this.reportId,
    required this.videoName,
    required this.totalProducts,
    required this.defectiveCount,
    required this.nonDefectiveCount,
    required this.reportDate,
    required this.productionLine,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      reportId: json['reportId'] ?? json['id'] ?? 0, // Try both field names
      videoName: json['videoName'] ?? '',
      totalProducts: json['totalProducts'] ?? 0,
      defectiveCount: json['defectiveCount'] ?? 0,
      nonDefectiveCount: json['nonDefectiveCount'] ?? 0,
      reportDate: json['reportDate'] ?? '',
      productionLine: json['productionLine'] != null
          ? ProductLine.fromJson(json['productionLine'])
          : ProductLine(
              id: 0,
              lineName: 'Unknown Production Line',
              description: '',
            ),
    );
  }
}

class ReportsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Report>? _reports;

  ReportsResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required List<Report>? reports,
  }) : _reports = reports;

  List<Report> get reports => _reports ?? [];

  factory ReportsResponse.fromJson(Map<String, dynamic> json) {
    return ReportsResponse(
      totalCount: json['totalCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 1,
      pageSize: json['pageSize'] ?? 10,
      totalPages: json['totalPages'] ?? 1,
      reports: _parseReports(json),
    );
  }

  static List<Report> _parseReports(Map<String, dynamic> json) {
    // Handle both single report and reports array
    if (json['items'] != null && json['items'] is List) {
      // For getAllReports endpoint - API returns 'items' field
      print(
        '📋 Parsing ${(json['items'] as List).length} reports from API response',
      );
      return (json['items'] as List)
          .map((report) => Report.fromJson(report))
          .toList();
    } else if (json['reports'] != null && json['reports'] is List) {
      // Fallback for different API structure
      return (json['reports'] as List)
          .map((report) => Report.fromJson(report))
          .toList();
    } else if (json['report'] != null) {
      // For single report endpoints - expects a single object
      return [Report.fromJson(json['report'])];
    } else {
      // Return empty list if no reports found
      print('⚠️ No reports/items found in JSON response');
      return [];
    }
  }
}

class StoreSessionRequest {
  final String sessionId;
  final int productionLineId;

  StoreSessionRequest({
    required this.sessionId,
    required this.productionLineId,
  });
}

class StoreSessionResponse {
  final String? message;
  final int reportId;

  StoreSessionResponse({this.message, required this.reportId});

  factory StoreSessionResponse.fromJson(Map<String, dynamic> json) {
    return StoreSessionResponse(
      message: json['message'] ?? '',
      reportId: json['reportId'] ?? 0,
    );
  }
}
