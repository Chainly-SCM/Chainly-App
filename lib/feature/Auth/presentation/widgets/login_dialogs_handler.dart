import 'package:chainly/core/Theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';

class LoginDialogsHandler {
  static bool _isNavigating = false;

  static void handleLoginState(BuildContext context, LoginState state) async {
    if (state is LoginLoading) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) =>
            Center(child: CircularProgressIndicator(color: AppColors.primary)),
      );
    } else if (state is LoginSuccess && !_isNavigating) {
      _isNavigating = true;

      try {
        // Close loading dialog first
        Navigator.of(context).pop();

        // Add a small delay to ensure dialog is closed and context is stable
        await Future.delayed(const Duration(milliseconds: 200));

        // Check if context is still valid before navigation
        if (context.mounted) {
          // Navigate to navBar and clear all previous routes
          Navigator.of(
            context,
          ).pushNamedAndRemoveUntil(Routes.navBar, (route) => false);
        }
      } catch (e) {
        // If navigation fails, try alternative approach
        if (context.mounted) {
          Navigator.of(context).pushReplacementNamed(Routes.navBar);
        }
      } finally {
        // Reset flag after navigation attempt
        _isNavigating = false;
      }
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
