import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/helpers/exports.dart';

class LogoutRepo {
  final ApiService apiService;
  final TokenStorage tokenStorage;

  LogoutRepo(this.apiService, this.tokenStorage);
  Future<void> logout() async {
    final token = await tokenStorage.getToken();

    try {
      await apiService.post(
        ApiConstants.logout,
        data: {'token': token},
      );
    } catch (e) {
      rethrow;
    }

    await tokenStorage.clearToken();
  }
}
  
