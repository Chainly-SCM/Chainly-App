// repos/report_summary_repo.dart
import 'dart:convert';

import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:dio/dio.dart';

class ReportSummaryRepo {
  final ApiService apiService;

  ReportSummaryRepo(this.apiService);

  Future<ReportSummaryModel> getReportSummary({
    required int productionLineId,
    required String startDate,
    required String endDate,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await apiService.get(
        ApiConstants.getInsightsForProductLine,
        queryParameters: {
          'productionLineId': productionLineId,
          'startDate': startDate,
          'endDate': endDate,
          'pageNumber': pageNumber,
          'pageSize': pageSize,
        },
      );

      final data = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      return ReportSummaryModel.fromJson(data);
    } on DioException {
      rethrow;
    }
  }
}
