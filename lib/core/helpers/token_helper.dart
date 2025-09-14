// Create utility functions
import 'package:chainly/config/token_storage.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:flutter/material.dart';

class TokenHelper {
  static final TokenStorage _tokenStorage = getIt<TokenStorage>();
  
  static Future<String?> getToken() => _tokenStorage.getToken();
  static Future<void> saveToken(String token) => _tokenStorage.saveToken(token);
  static Future<void> clearToken() => _tokenStorage.clearToken();
  static Future<bool> hasToken() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

    static Future<void> logout(BuildContext context) async {
    await clearToken();
    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.login,
      (route) => false,
    );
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