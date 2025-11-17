part of 'change_password_cubit.dart';

abstract class ChangePasswordState {}

class ChangePasswordInitial extends ChangePasswordState {}

class ChangePasswordLoading extends ChangePasswordState {}

class ChangePasswordSuccess extends ChangePasswordState {}

class ChangePasswordError extends ChangePasswordState {
  final String message;

  /// Optional map of field name -> error message for inline display
  final Map<String, String>? fieldErrors;

  ChangePasswordError(this.message, {this.fieldErrors});
}
