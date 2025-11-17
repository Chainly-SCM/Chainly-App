import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_remote_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/models/profile_model.dart';

class ProfileRepository {
  final ProfileRemoteDataSource remote;
  final ProfileLocalDataSource local;
  ProfileRepository(this.remote, this.local);

  Future<ProfileModel> getProfile() async {
    try {
      final profile = await remote.fetchProfile();
      await local.saveProfile(profile);
      return profile;
    } catch (e) {
      final cached = await local.getProfile();
      if (cached != null) return cached;
      rethrow;
    }
  }

  Future<void> changePassword({

    required String email,
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    return remote.changePassword(
      email: email,
      currentPassword: currentPassword,
      newPassword: newPassword,
      newPasswordConfirm: newPasswordConfirm,
    );
  }
}
