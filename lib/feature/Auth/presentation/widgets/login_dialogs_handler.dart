import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';

class LoginDialogsHandler {
  static void handleLoginState(BuildContext context, LoginState state) async {
    if (state is LoginLoading) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );
    } else if (state is LoginSuccess) {
      Navigator.of(context).pop(); // Close loading
      showCustomDialog(
        context,
        title: "Success",
        message: "Login successful",
        isSuccess: true,
        onPressed: () {
          Navigator.pop(context);
          Navigator.pushNamedAndRemoveUntil(
            context,
            Routes.navBar,
            (route) => false,
          );
        },
      );
    } else if (state is LoginFailure) {
      Navigator.of(context).pop(); // Close loading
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
