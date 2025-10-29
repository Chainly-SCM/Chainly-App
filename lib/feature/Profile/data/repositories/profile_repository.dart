import 'package:chainly/feature/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/feature/Profile/data/datasources/profile_remote_datasource.dart';
import 'package:chainly/feature/Profile/data/models/profile_model.dart';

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
}
