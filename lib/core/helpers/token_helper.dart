// Create utility functions
import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:flutter/material.dart';

class TokenHelper {
  static final TokenStorage _tokenStorage = getIt<TokenStorage>();

  static Future<String?> getToken() => _tokenStorage.getToken();
  static Future<void> saveToken(
    String token, {
    String? refreshToken,
    DateTime? accessExpiry,
    DateTime? refreshExpiry,
    bool remember = false,
  }) => _tokenStorage.saveToken(
    token,
    refreshToken: refreshToken,
    accessExpiry: accessExpiry,
    refreshExpiry: refreshExpiry,
    remember: remember,
  );
  static Future<void> clearToken() => _tokenStorage.clearToken();
  static Future<String?> getRefreshToken() => _tokenStorage.getRefreshToken();
  static Future<DateTime?> getTokenExpiry() => _tokenStorage.getTokenExpiry();
  static Future<DateTime?> getRefreshTokenExpiry() =>
      _tokenStorage.getRefreshTokenExpiry();
  static Future<bool> getRememberMe() => _tokenStorage.getRememberMe();
  static Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  static Future<void> logout(BuildContext context) async {
    await clearToken();
    Navigator.pushNamedAndRemoveUntil(context, Routes.login, (route) => false);
  }
}

// // Use in any screen
// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: FutureBuilder<String?>(
//         future: TokenHelper.getToken(),
//         builder: (context, snapshot) {
//           return Text('Token: ${snapshot.data ?? 'No token'}');
//         },
//       ),
//     );
//   }
// }
