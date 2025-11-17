import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:dio/dio.dart';

class ProductionLineRepo {
  final ApiService apiService;

  ProductionLineRepo(this.apiService);

  /// Get all production lines with pagination
  Future<ProductLineResponse> getAllProductionLines({
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    try {
      final response = await apiService.get(
        ApiConstants.getProductLines,
        queryParameters: {'pageNumber': pageNumber, 'pageSize': pageSize},
      );

      return ProductLineResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch production lines',
      );
    }
  }

  /// Create a new production line
  Future<ProductLine> createProductionLine(
    CreateProductLineRequest request,
  ) async {
    try {
      final response = await apiService.post(
        ApiConstants.createProductLine,
        data: request.toJson(),
      );

      return ProductLine.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to create production line',
      );
    }
  }
}
