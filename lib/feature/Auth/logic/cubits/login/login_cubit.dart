import 'package:bloc/bloc.dart';
import 'package:chainly/config/token_storage.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/feature/Auth/data/models/Login/login_response_model.dart';
import 'package:dio/dio.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;
  final TokenStorage _tokenStorage;

  LoginCubit(this.loginRepo, this._tokenStorage) : super(LoginInitial());

  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final response = await loginRepo.login(email, password);

      if (response.token.isNotEmpty) {
        await _tokenStorage.saveToken(response.token);
      }

      emit(LoginSuccess(response));
    } on DioException catch (e) {
      final errorMessage =
          e.response?.data["message"] ?? "Something went wrong!";
      emit(LoginFailure(errorMessage));
    } catch (errorMessage) {
      emit(LoginFailure(errorMessage.toString()));
    }
  }
}
