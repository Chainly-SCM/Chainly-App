import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';
import 'package:dio/dio.dart';

class ReportsRepository {
  final ApiService apiService;

  ReportsRepository(this.apiService);

  /// Store session ID with production line ID
  Future<StoreSessionResponse> storeSessionId(
    String sessionId,
    int productionLineId,
  ) async {
    try {
      final endpoint = ApiConstants.storeSessionId
          .replaceAll(':id', sessionId)
          .replaceAll(':productionLineId', productionLineId.toString());

      final response = await apiService.post(endpoint);

      return StoreSessionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to store session ID',
      );
    }
  }

  /// Get all reports with pagination
  Future<ReportsResponse> getAllReports({
    int pageNumber = 1,
    int pageSize = 10,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {
        'pageNumber': pageNumber,
        'pageSize': pageSize,
      };

      if (startDate != null && startDate.isNotEmpty) {
        queryParams['startDate'] = startDate;
      }

      if (endDate != null && endDate.isNotEmpty) {
        queryParams['endDate'] = endDate;
      }

      final response = await apiService.get(
        ApiConstants.getAllReports,
        queryParameters: queryParams,
      );

      return ReportsResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Failed to fetch reports');
    }
  }

  /// Get report by ID
  Future<Report> getReportById(int reportId) async {
    try {
      final endpoint = ApiConstants.getReportsWithId.replaceAll(
        ':reportId',
        reportId.toString(),
      );
      final response = await apiService.get(endpoint);

      // Extract the report object from the response
      final reportData = response.data['report'];
      if (reportData == null) {
        throw Exception('Report data not found in API response');
      }

      return Report.fromJson(reportData);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch report details',
      );
    }
  }
}
