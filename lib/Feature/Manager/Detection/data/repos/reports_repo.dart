import 'dart:convert';

import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_model.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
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
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  /// Get all reports with pagination
  Future<ReportsResponse> getAllReports({
    int pageNumber = 1,
    int pageSize = 10,
    String? search,
    String? startDate,
    String? endDate,
  }) async {
    try {
      final Map<String, dynamic> queryParams = {
        'pageNumber': pageNumber,
        'pageSize': pageSize,
      };

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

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

      final data = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      return ReportsResponse.fromJson(data);
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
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

      final data = response.data is String
          ? jsonDecode(response.data) as Map<String, dynamic>
          : response.data as Map<String, dynamic>;

      return Report.fromJson(data);
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
