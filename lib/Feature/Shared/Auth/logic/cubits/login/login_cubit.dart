import 'package:bloc/bloc.dart';
import 'package:chainly/Config/token_storage.dart';
// removed unused imports: api_error and api_exceptions are not used here
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/login/login_response_model.dart';
import 'package:dio/dio.dart';
import 'dart:async';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;
  final TokenStorage _tokenStorage;

  LoginCubit(this.loginRepo, this._tokenStorage) : super(LoginInitial());

  Future<void> login(
    String email,
    String password, {
    bool rememberMe = false,
    required bool isCustomer,
  }) async {
    emit(LoginLoading());
    try {
      final response = await loginRepo
          .login(email, password, rememberMe: rememberMe, isCustomer: isCustomer)
          .timeout(const Duration(seconds: 15));

      if (response.token.isNotEmpty) {
        final accessExpiry = DateTime.now().add(const Duration(days: 1));
        final refreshExpiry =
            response.refreshTokenExpiration ??
            DateTime.now().add(const Duration(days: 10));
        await _tokenStorage.saveToken(
          response.token,
          accessExpiry: accessExpiry,
          refreshExpiry: refreshExpiry,
          remember: rememberMe,
        );
      }

      emit(LoginSuccess(response));
    } on DioException catch (e) {
      // Handle common HTTP errors with friendly messages.
      if (e.response?.statusCode == 401) {
        emit(
          LoginFailure('There is something wrong with the email or password'),
        );
        return;
      }

      // For other Dio exceptions (network, server, etc.) emit a generic message
      // including available information for debugging.
      final message = e.message ?? 'Network error occurred. Please try again.';
      emit(LoginFailure(message));
    } on TimeoutException catch (_) {
      emit(
        LoginFailure('Request timed out. Check your connection and try again.'),
      );
    } catch (e) {
      // Non-Dio errors: emit their string representation
      emit(LoginFailure(e.toString()));
    }
  }
}
