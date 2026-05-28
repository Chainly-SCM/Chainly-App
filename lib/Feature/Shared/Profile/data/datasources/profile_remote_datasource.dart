import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Shared/Profile/data/models/profile_model.dart';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';

class ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSource(this.apiService);

  Future<ProfileModel> fetchProfile() async {
    // Prefer role-based endpoint selection when role is cached
    try {
      final role = CacheHelper.getString(key: CacheConstants.userRole);
      if (role != null && role.toLowerCase().contains('customer')) {
        final resp = await apiService.get(ApiConstants.getCustomerProfile);
        if (resp.data != null && resp.data is Map<String, dynamic>) {
          return ProfileModel.fromJson(resp.data);
        }
        throw Exception('Customer profile endpoint returned invalid data');
      }

      if (role != null && role.toLowerCase().contains('manager')) {
        final resp = await apiService.get(ApiConstants.getManagerProfile);
        if (resp.data != null && resp.data is Map<String, dynamic>) {
          return ProfileModel.fromJson(resp.data);
        }
        throw Exception('Manager profile endpoint returned invalid data');
      }
    } catch (e) {
      // If reading cache or calling role-specific endpoint failed, fall back to trying both endpoints
    }

    // Fallback: try manager first then customer
    try {
      final response = await apiService.get(ApiConstants.getManagerProfile);
      if (response.data != null && response.data is Map<String, dynamic>) {
        return ProfileModel.fromJson(response.data);
      }
    } catch (_) {}

    final resp2 = await apiService.get(ApiConstants.getCustomerProfile);
    if (resp2.data != null && resp2.data is Map<String, dynamic>) {
      return ProfileModel.fromJson(resp2.data);
    }

    throw Exception('Failed to fetch profile from known endpoints');
  }

  /// Call change password endpoint
  /// Expects an object with keys: email, currentPassword, newPassword, newPasswordConfirm
  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    final body = {
      'email': email,
      'currentPassword': currentPassword,
      'newPassword': newPassword,
      'newPasswordConfirm': newPasswordConfirm,
    };
    try {
      final response = await apiService.post(
        ApiConstants.changePassword,
        data: body,
      );

      if (response.statusCode == 200) return;

      final message =
          response.data?.toString() ??
          'Failed to change password. Status: ${response.statusCode}';
      throw Exception(message);
    } catch (e) {
      // If DioException was thrown, try to extract response details
      try {
        // `e` may be a DioException thrown by ApiService; rethrow a clearer message
        final err = e as dynamic;
        final resp = err.response;
        if (resp != null) {
          final bodyMsg = resp.data?.toString() ?? '';
          throw Exception('HTTP ${resp.statusCode}: $bodyMsg');
        }
      } catch (_) {}
      rethrow;
    }
  }
}
