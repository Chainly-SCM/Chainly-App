class Report {
  final int reportId;
  final String startedAt;
  final String videoName;
  final int productionLineId;
  final String productionLineName;

  // Detail fields (available from getReportById endpoint)
  final int totalProducts;
  final int goodProducts;
  final int defectiveProducts;
  final double goodRatio;
  final double defectiveRatio;

  Report({
    required this.reportId,
    required this.startedAt,
    required this.videoName,
    required this.productionLineId,
    required this.productionLineName,
    this.totalProducts = 0,
    this.goodProducts = 0,
    this.defectiveProducts = 0,
    this.goodRatio = 0,
    this.defectiveRatio = 0,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      reportId: json['reportId'] as int? ?? json['id'] as int? ?? 0,
      startedAt: (json['startedAt'] as String?) ?? '',
      videoName: (json['videoName'] as String?) ?? '',
      productionLineId: json['productionLineId'] as int? ?? 0,
      productionLineName: (json['productionLineName'] as String?) ?? '',
      totalProducts: json['totalProducts'] as int? ?? 0,
      goodProducts: json['goodProducts'] as int? ?? 0,
      defectiveProducts: json['defectiveProducts'] as int? ?? 0,
      goodRatio: (json['goodRatio'] as num?)?.toDouble() ?? 0,
      defectiveRatio: (json['defectiveRatio'] as num?)?.toDouble() ?? 0,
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
