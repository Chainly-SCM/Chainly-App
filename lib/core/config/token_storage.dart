import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class TokenStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  static const _accessKey = 'auth_access_token';
  static const _refreshKey = 'auth_refresh_token';
  static const _expiryKey = 'auth_token_expiry';
  static const _refreshExpiryKey = 'auth_refresh_expiry';
  static const _rememberKey = 'auth_remember_me';

  Future<void> saveToken(
    String accessToken, {
    String? refreshToken,
    DateTime? accessExpiry,
    DateTime? refreshExpiry,
    bool remember = false,
  }) async {
    await _storage.write(key: _accessKey, value: accessToken);
    if (refreshToken != null) {
      await _storage.write(key: _refreshKey, value: refreshToken);
    }

    final aExp = accessExpiry ?? DateTime.now().add(const Duration(days: 1));
    await _storage.write(key: _expiryKey, value: aExp.toIso8601String());

    final rExp = refreshExpiry ?? DateTime.now().add(const Duration(days: 10));
    await _storage.write(key: _refreshExpiryKey, value: rExp.toIso8601String());

    await _storage.write(key: _rememberKey, value: remember ? '1' : '0');
  }

  Future<String?> getToken() async => await _storage.read(key: _accessKey);

  Future<String?> getRefreshToken() async =>
      await _storage.read(key: _refreshKey);

  Future<DateTime?> getTokenExpiry() async {
    final s = await _storage.read(key: _expiryKey);
    if (s == null) return null;
    try {
      return DateTime.parse(s);
    } catch (_) {
      return null;
    }
  }

  Future<DateTime?> getRefreshTokenExpiry() async {
    final s = await _storage.read(key: _refreshExpiryKey);
    if (s == null) return null;
    try {
      return DateTime.parse(s);
    } catch (_) {
      return null;
    }
  }

  Future<bool> getRememberMe() async {
    final s = await _storage.read(key: _rememberKey);
    return s == '1';
  }

  Future<void> clearToken() async {
    await _storage.delete(key: _accessKey);
    await _storage.delete(key: _refreshKey);
    await _storage.delete(key: _expiryKey);
    await _storage.delete(key: _refreshExpiryKey);
    await _storage.delete(key: _rememberKey);
  }
}
