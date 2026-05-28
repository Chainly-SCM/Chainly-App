import 'dart:async';

import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:dio/dio.dart';

/// Dio interceptor that adds Authorization header and handles token refresh.
class AuthInterceptor extends Interceptor {
  final Dio dio;
  final TokenStorage _tokenStorage = getIt<TokenStorage>();

  bool _refreshing = false;
  Completer<void>? _refreshCompleter;

  AuthInterceptor(this.dio);

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenStorage.getToken();
      final expiry = await _tokenStorage.getTokenExpiry();

      if (token != null && token.isNotEmpty) {
        // If token is about to expire within 60 seconds, refresh first
        if (expiry != null &&
            DateTime.now().isAfter(expiry.subtract(Duration(seconds: 60)))) {
          await _performRefreshIfNeeded();
        }

        final current = await _tokenStorage.getToken();
        if (current != null && current.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $current';
        }
      }
    } catch (_) {}

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    final status = err.response?.statusCode;
    final resp = err.response?.data;

    final tokenInvalid =
        status == 401 ||
        (resp is Map && resp.values.toString().contains('Token is invalid')) ||
        (resp is String && resp.contains('Token is invalid'));

    if (tokenInvalid) {
      try {
        await _performRefreshIfNeeded();

        // retry original request
        final requestOptions = err.requestOptions;
        final newToken = await _tokenStorage.getToken();
        if (newToken != null) {
          requestOptions.headers['Authorization'] = 'Bearer $newToken';
        }

        final response = await dio.fetch(requestOptions);
        return handler.resolve(response);
      } catch (e) {
        // refresh failed -> clear and rethrow
        await _tokenStorage.clearToken();
        return handler.next(err);
      }
    }

    return handler.next(err);
  }

  Future<void> _performRefreshIfNeeded() async {
    if (_refreshing) {
      await _refreshCompleter?.future;
      return;
    }

    _refreshing = true;
    _refreshCompleter = Completer();

    try {
      final refreshToken = await _tokenStorage.getRefreshToken();
      final refreshExpiry = await _tokenStorage.getRefreshTokenExpiry();
      if (refreshToken == null) throw Exception('No refresh token');
      if (refreshExpiry != null && DateTime.now().isAfter(refreshExpiry)) {
        throw Exception('Refresh token expired');
      }

      // Use a separate Dio instance to avoid recursion with this interceptor
      final refreshDio = Dio(BaseOptions(baseUrl: dio.options.baseUrl));
      final resp = await refreshDio.get(ApiConstants.refreshToken);

      final data = resp.data;
      final newAccess = data['token'] as String?;

      DateTime? newRefreshExpiry;
      if (data['refreshTokenExpiration'] != null) {
        try {
          newRefreshExpiry = DateTime.parse(data['refreshTokenExpiration']);
        } catch (_) {}
      }

      if (newAccess == null) throw Exception('Refresh failed');

      final accessExpiry = DateTime.now().add(const Duration(days: 1));
      final refreshExpiryFinal =
          newRefreshExpiry ?? DateTime.now().add(const Duration(days: 10));

      await _tokenStorage.saveToken(
        newAccess,
        accessExpiry: accessExpiry,
        refreshExpiry: refreshExpiryFinal,
        remember: await _tokenStorage.getRememberMe(),
      );
    } finally {
      _refreshing = false;
      _refreshCompleter?.complete();
      _refreshCompleter = null;
    }
  }
}
