import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:flutter/material.dart';

class DialogsHandler {
  static void handleForgetPasswordState(
      BuildContext context, ForgetPasswordState state, String email) {
    if (state is ForgetPasswordLoading) {
      showCustomDialog(
        context,
        title: "Loading",
        message: "Please wait...",
        isSuccess: true,
        onPressed: () => Navigator.pop(context),
      );
    } else if (state is ForgetPasswordSuccess) {
      showCustomDialog(
        context,
        title: "Success",
        message: state.response.message ?? "Reset code sent to email",
        isSuccess: true,
        onPressed: () {
          Navigator.pop(context);
          Navigator.pushNamed(
            context,
            Routes.verifyPasswordOtp,
            arguments: email,
          );
        },
      );
    } else if (state is ForgetPasswordFailure) {
      showCustomDialog(
        context,
        title: "Error",
        message: state.error,
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
    }
  }
}
