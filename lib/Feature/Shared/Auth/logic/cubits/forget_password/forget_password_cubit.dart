import 'package:bloc/bloc.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/forget_password/forget_password_response.dart';
import 'package:dio/dio.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/forget_password_repo.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  final ForgretPasswordRepo forgetPasswordRepo;

  ForgetPasswordCubit(this.forgetPasswordRepo) : super(ForgetPasswordInitial());

  Future<void> forgetPassword(String email) async {
    emit(ForgetPasswordLoading());
    try {
      final response = await forgetPasswordRepo.forgetPassword(email);
      emit(ForgetPasswordSuccess(response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data["message"] ?? "Something went wrong!";
      emit(ForgetPasswordFailure(errorMessage));
    } catch (e) {
      emit(ForgetPasswordFailure(e.toString()));
    }
  }
}
