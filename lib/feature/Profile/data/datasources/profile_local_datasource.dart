import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/config/cache/cache_helper.dart';
import 'package:chainly/feature/Profile/data/models/profile_model.dart';

class ProfileLocalDataSource {
  Future<void> saveProfile(ProfileModel profile) async {
    await CacheHelper.set(
      key: CacheConstants.userProfile,
      value: profile.toRawJson(),
    );
  }

  Future<ProfileModel?> getProfile() async {
    final raw = CacheHelper.getString(key: CacheConstants.userProfile);
    if (raw == null || raw.isEmpty) return null;
    try {
      return ProfileModel.fromRawJson(raw);
    } catch (_) {
      return null;
    }
  }
}
