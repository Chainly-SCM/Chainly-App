
part of 'login_cubit.dart';
abstract class LoginState {
  final LoginResponse? loginResponse;
  
  LoginState({
    this.loginResponse,
    // other parameters...
  });
}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final LoginResponse response;
  LoginSuccess(this.response);
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure(this.error);
}
