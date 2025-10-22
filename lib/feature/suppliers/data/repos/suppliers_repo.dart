import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/suppliers/data/models/supplier_model.dart';
import 'package:dio/dio.dart';

class SuppliersRepository {
  final ApiService apiService;

  SuppliersRepository(this.apiService);

  /// Fetch suppliers from server with pagination, optional search and sort
  Future<SuppliersResponse> getSuppliers({
    int page = 1,
    int pageSize = 10,
    String? search,
    String? sortType, // expected 'asc' or 'desc'
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {
        'pageNumber': page,
        'pageSize': pageSize,
      };

      if (search != null && search.isNotEmpty)
        queryParameters['search'] = search;
      if (sortType != null && sortType.isNotEmpty)
        queryParameters['sortType'] = sortType;

      final response = await apiService.get(
        ApiConstants.getAllSuppliers,
        queryParameters: queryParameters,
      );

      return SuppliersResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch suppliers',
      );
    }
  }
}

class SuppliersResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Supplier> items;

  SuppliersResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory SuppliersResponse.fromJson(Map<String, dynamic> json) {
    final items =
        (json['items'] as List<dynamic>?)
            ?.map((e) => Supplier.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

    return SuppliersResponse(
      totalCount: json['totalCount'] as int? ?? 0,
      pageNumber: json['pageNumber'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? items.length,
      totalPages: json['totalPages'] as int? ?? 1,
      items: items,
    );
  }
}
