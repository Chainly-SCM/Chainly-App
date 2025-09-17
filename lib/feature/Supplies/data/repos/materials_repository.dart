import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Supplies/data/models/materials/material_response.dart';
import 'package:dio/dio.dart';

class MaterialsRepository {
    final ApiService apiService;

  MaterialsRepository(this.apiService);

  Future<MaterialsResponse> fetchMaterials({
    required int pageNumber,
    int pageSize = 10,
    String sortOrder = '',
    String search = '',
  }) async {
    final response = await apiService.get(
      ApiConstants.getAllMaterials ,
      queryParameters: {
        'pageNumber': pageNumber,
        'pageSize': pageSize,
        'sortOrder': sortOrder,
        'search': search,
      },
    );

    return MaterialsResponse.fromJson(response.data);
  }
}
