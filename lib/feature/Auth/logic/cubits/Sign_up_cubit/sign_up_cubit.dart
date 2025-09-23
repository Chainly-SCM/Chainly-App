import 'package:bloc/bloc.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:dio/dio.dart';
import 'package:chainly/core/helpers/exports.dart';
import '../../../data/models/Signup/sign_up_request_model.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo signUpRepo;
  SignUpCubit(this.signUpRepo) : super(SignUpInitial());

  Future<void> register(SignUpRequest request) async {
    emit(SignUpLoading());
    try {
      final response = await signUpRepo.register(request);
      await CacheHelper.set(
        key: CacheConstants.userFirstName,
        value: request.fullName.split(" ").first,
      );
      emit(SignUpSuccess(request.email, response.message));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is DioException) {
        if (error.response?.data != null &&
            error.response?.data["message"] != null) {
          errorMessage = error.response!.data["message"];
        }
      }
      emit(SignUpFailure(errorMessage));
    }
  }
}
