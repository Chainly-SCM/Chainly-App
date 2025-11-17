import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Feature/Manager/Supplies/data/models/suppliers/supplier_response.dart';


class SuppliersRepository {
  final ApiService api;
  SuppliersRepository(this.api);

  Future<SuppliersResponse> fetchSuppliers({
    required int materialId,
    int pageNumber = 1,
    int pageSize = 10,
    String sortOrder = '',
    String search = '',
  }) async {
    final res = await api.get(
      '${ApiConstants.getMaterialById}/$materialId',
      queryParameters: {
        'pageNumber': pageNumber,
        'pageSize': pageSize,
        'sortOrder': sortOrder,
        'search': search,
      },
    );
    return SuppliersResponse.fromJson(res.data);
  }
}
