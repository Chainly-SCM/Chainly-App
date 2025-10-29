import 'package:dio/dio.dart';
import 'package:chainly/core/networking/api_exceptions.dart';
import 'package:chainly/core/networking/dio_client.dart';

class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  /// CRUD METHODS

  /// get
  Future<Response<dynamic>> get(
    String endPoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dioClient.dio.get(
        endPoint,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } on DioException catch (e) {
      rethrow;
    }
  }

  /// post
  Future<Response<dynamic>> post(
    String endPoint, {
    dynamic data,
    Options? options,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        endPoint,
        data: data,
        options: options,
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// put || update
  Future<Response<dynamic>> put(String endPoint, {dynamic data}) async {
    try {
      final response = await _dioClient.dio.put(endPoint, data: data);
      return response;
    } on DioException {
      rethrow;
    }
  }

  /// delete
  Future<Response<dynamic>> delete(String endPoint, {dynamic data}) async {
    try {
      final response = await _dioClient.dio.delete(endPoint, data: data);
      return response;
    } on DioException {
      rethrow;
    }
  }

  Future<Response<dynamic>> postFormData(
    String endpoint, {
    FormData? data,
    Options? options,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        endpoint,
        data: data,
        options: options ?? Options(contentType: 'multipart/form-data'),
      );
      return response;
    } on DioException {
      rethrow;
    }
  }

  Future<Response<dynamic>> patch(
    String endpoint, {
    Map<String, dynamic>? data,
  }) async {
    try {
      final response = await _dioClient.dio.patch(endpoint, data: data);
      return response;
    } on DioException {
      rethrow;
    }
  }
}
