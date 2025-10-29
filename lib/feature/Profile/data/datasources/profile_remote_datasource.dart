import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Profile/data/models/profile_model.dart';

class ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSource(this.apiService);

  Future<ProfileModel> fetchProfile() async {
    final response = await apiService.get(ApiConstants.getUserProfile);
    // response.data expected to be a Map<String, dynamic>
    return ProfileModel.fromJson(response.data);
  }
}
