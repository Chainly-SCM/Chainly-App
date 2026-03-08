import 'package:bloc/bloc.dart';
import 'package:chainly/Feature/Shared/Profile/data/models/profile_model.dart';
import 'package:chainly/Feature/Shared/Profile/data/repositories/profile_repository.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository repository;

  ProfileCubit(this.repository) : super(ProfileInitial());

  Future<void> fetchProfile() async {
    emit(ProfileLoading());
    try {
      final profile = await repository.getProfile();
      emit(ProfileLoaded(profile));
    } on DioException catch (e) {
      emit(ProfileError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProfileError(e.toString()));
    }
  }
}
