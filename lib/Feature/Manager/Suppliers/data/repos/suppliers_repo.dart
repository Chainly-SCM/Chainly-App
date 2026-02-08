import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/supplier_model.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/supplier_detail_model.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/material_model.dart';
import 'package:chainly/core/networking/api_error.dart';
import 'package:chainly/core/networking/api_exceptions.dart';
import 'package:dio/dio.dart';

class SuppliersRepository {
  final ApiService apiService;

  SuppliersRepository(this.apiService);

  /// Fetch suppliers from server with pagination, optional search and sort
  Future<SuppliersCarbonResponse> getSuppliers({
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

      return SuppliersCarbonResponse.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  /// Fetch a single supplier detail by id
  Future<SupplierDetail> getSupplierById(int id) async {
    try {
      final response = await apiService.get(
        ApiConstants.getSupplierById + id.toString(),
      );

      final data = response.data as Map<String, dynamic>;
      final supplierJson = (data['supplier'] as Map<String, dynamic>?) ?? data;

      return SupplierDetail.fromJson(supplierJson as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  /// Fetch materials (carbon data) with pagination
  Future<MaterialsResponse> getMaterials({
    int page = 1,
    int pageSize = 10,
    String? search,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {
        'pageNumber': page,
        'pageSize': pageSize,
      };

      if (search != null && search.isNotEmpty)
        queryParameters['search'] = search;

      final response = await apiService.get(
        ApiConstants.getAllMaterials,
        queryParameters: queryParameters,
      );

      final data = response.data as Map<String, dynamic>;
      final payload = (data['materials'] as Map<String, dynamic>?) ?? data;

      return MaterialsResponse.fromJson(payload);
    } on DioException catch (e) {
      throw ApiExceptions.handleError(e);
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}

class SuppliersCarbonResponse {
  final int totalCount;
  final int pageNumber;
  final int pageSize;
  final int totalPages;
  final List<Supplier> items;

  SuppliersCarbonResponse({
    required this.totalCount,
    required this.pageNumber,
    required this.pageSize,
    required this.totalPages,
    required this.items,
  });

  factory SuppliersCarbonResponse.fromJson(Map<String, dynamic> json) {
    final items =
        (json['items'] as List<dynamic>?)
            ?.map((e) => Supplier.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

    return SuppliersCarbonResponse(
      totalCount: json['totalCount'] as int? ?? 0,
      pageNumber: json['pageNumber'] as int? ?? 1,
      pageSize: json['pageSize'] as int? ?? items.length,
      totalPages: json['totalPages'] as int? ?? 1,
      items: items,
    );
  }
}
