import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Shared/Profile/data/models/profile_model.dart';

class ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSource(this.apiService);

  Future<ProfileModel> fetchProfile() async {
    try {
      // Try manager user endpoint first
      final response = await apiService.get(ApiConstants.getUserProfile);
      if (response.data != null && response.data is Map<String, dynamic>) {
        return ProfileModel.fromJson(response.data);
      }
    } catch (e) {
      // ignore and try customer endpoint below
    }

    // Fallback: try customer endpoint which may return `phone` instead of `companyName`
    final resp2 = await apiService.get(ApiConstants.customerProfile);
    if (resp2.data != null && resp2.data is Map<String, dynamic>) {
      return ProfileModel.fromJson(resp2.data);
    }

    // If neither returned usable data, throw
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
