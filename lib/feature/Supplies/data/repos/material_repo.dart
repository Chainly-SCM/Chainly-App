import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:dio/dio.dart';
import 'package:chainly/feature/Supplies/data/models/material_model.dart';

class MaterialRepo {
  final ApiService apiService;
  MaterialRepo(this.apiService);

  Future<MaterialResponseModel> getAllMaterials({
    int pageNumber = 1,
    int pageSize = 10,
    String search = '',
    String sortOrder = 'asc',
  }) async {
    try {
      final queryParams = {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
        'search': search,
        'sortOrder': sortOrder,
      };

      final response = await apiService.get(
        ApiConstants.getAllMaterials,
        queryParameters: queryParams,
      );
      return MaterialResponseModel.fromJson(response.data);
    } on DioError catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch materials',
      );
    }
  }

  // Fetch material by ID - FIXED
  Future<MaterialModel> getMaterialById(int id) async {
    try {
      final endpoint = '${ApiConstants.getMaterialById}$id';
      final response = await apiService.get(endpoint);
      return MaterialModel.fromJson(response.data);
    } on DioError catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch material with ID $id',
      );
    }
  }
}