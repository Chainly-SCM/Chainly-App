import 'package:bloc/bloc.dart';
import 'package:chainly/config/token_storage.dart';
// removed unused imports: api_error and api_exceptions are not used here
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
      

      if (e.response?.statusCode == 401) {
        // Always emit friendly invalid-credentials message
        emit(
          LoginFailure('There is something wrong with the email or password'),
        );
        return;
      }

    
    } catch (e) {
      // Non-Dio errors: emit their string representation
      emit(LoginFailure(e.toString()));
    }
  }
}
