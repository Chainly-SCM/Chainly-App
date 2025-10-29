import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/config/cache/cache_helper.dart';
import 'package:chainly/core/helpers/token_helper.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:chainly/core/networking/api_constants.dart';

class ApiService {
  final Dio dio;

  ApiService(this.dio) {
    dio.options.baseUrl = ApiConstants.apiBaseUrl;
    dio.options.connectTimeout = const Duration(minutes: 1);
    dio.options.receiveTimeout = const Duration(minutes: 1);

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          String? token = await TokenHelper.getToken();
          token ??= await CacheHelper.getSecureData(
            key: CacheConstants.userToken,
          );

          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          options.headers['Content-Type'] = 'application/json';
          options.headers['Accept'] = 'application/json';
          handler.next(options);
        },
        onError: (error, handler) async {
          // If the server returns 401, clear stored tokens and
          // forward a clearer DioException message so callers can show
          // a user-friendly 'not authorized' message.
          if (error.response?.statusCode == 401) {
            await TokenHelper.clearToken();
            await CacheHelper.deleteSecureData(key: CacheConstants.userToken);

            // Create a new DioException with a friendly message while preserving
            // original response and requestOptions so upstream code can inspect them.
            final unauthorizedError = DioException(
              requestOptions: error.requestOptions,
              response: error.response,
              message: 'You are not authorized',
              type: error.type,
              error: error.error,
              stackTrace: error.stackTrace,
            );

            handler.next(unauthorizedError);
            return;
          }

          handler.next(error);
        },
      ),
    );

    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: false,
        maxWidth: 90,
      ),
    );
  }

  Future<Response> post(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.post(endpoint, data: data);
  }

  Future<Response> postFormData(String endpoint, {FormData? data}) async {
    return await dio.post(endpoint, data: data);
  }

  Future<Response> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    bool forcePlain = false,
  }) async {
    final mergedOptions =
        options ??
        Options(
          responseType: forcePlain ? ResponseType.plain : ResponseType.json,
        );

    return await dio.get(
      endpoint,
      queryParameters: queryParameters,
      options: mergedOptions,
    );
  }

  Future<Response> put(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.put(endpoint, data: data);
  }

  Future<Response> delete(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.delete(endpoint, data: data);
  }

  Future<Response> patch(String endpoint, {Map<String, dynamic>? data}) async {
    return await dio.patch(endpoint, data: data);
  }
}
