import 'package:chainly/feature/Detection/data/models/product_lines/product_line_model.dart';

class Report {
  final int id;
  final String videoName;
  final String videoUrl;
  final String date;
  final bool isDefected;
  final double defectRate;
  final String sessionId;
  final ProductLine productionLine;

  Report({
    required this.id,
    required this.videoName,
    required this.videoUrl,
    required this.date,
    required this.isDefected,
    required this.defectRate,
    required this.sessionId,
    required this.productionLine,
  });

  factory Report.fromJson(Map<String, dynamic> json) {
    return Report(
      id: json['id'] ?? 0,
      videoName: json['videoName'] ?? '',
      videoUrl: json['videoUrl'] ?? '',
      date: json['date'] ?? '',
      isDefected: json['isDefected'] ?? false,
      defectRate: (json['defectRate'] ?? 0.0).toDouble(),
      sessionId: json['sessionId'] ?? '',
      productionLine: json['productionLine'] != null
          ? ProductLine.fromJson(json['productionLine'])
          : ProductLine(id: 0, lineName: '', description: ''),
    );
  }
}

class ReportsResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Report> items;

  ReportsResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory ReportsResponse.fromJson(Map<String, dynamic> json) {
    return ReportsResponse(
      totalCount: json['totalCount'] ?? 0,
      pageNumber: json['pageNumber'] ?? 1,
      pageSize: json['pageSize'] ?? 10,
      totalPages: json['totalPages'] ?? 1,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => Report.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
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
  final String message;
  final Report? report; // Add report field to get the created report with ID

  StoreSessionResponse({required this.message, this.report});

  factory StoreSessionResponse.fromJson(Map<String, dynamic> json) {
    return StoreSessionResponse(
      message: json['message'] ?? '',
      report: json['report'] != null
          ? Report.fromJson(json['report'] as Map<String, dynamic>)
          : null,
    );
  }
}
