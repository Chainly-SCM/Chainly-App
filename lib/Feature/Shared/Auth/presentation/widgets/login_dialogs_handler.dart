import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/helpers/ui_helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/show_custom_dialog.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';

class LoginDialogsHandler {
  static bool _isNavigating = false;

  static void handleLoginState(BuildContext context, LoginState state) async {
    if (state is LoginLoading) {
      debugPrint('🔐 LoginDialogsHandler: showing loading dialog (root)');
      showDialog(
        context: context,
        barrierDismissible: false,
        useRootNavigator: true,
        builder: (_) =>
            centeredCupertinoLoader(color: AppColors.white, size: 30),
      );
    } else if (state is LoginSuccess && !_isNavigating) {
      _isNavigating = true;

      try {
        // Close loading dialog first (from root navigator)
        debugPrint(
          '🔐 LoginDialogsHandler: attempting to pop loading dialog (root)',
        );
        final rootNav = Navigator.of(context, rootNavigator: true);
        if (rootNav.canPop()) {
          rootNav.pop();
          debugPrint('🔐 LoginDialogsHandler: popped loading dialog');
        } else {
          debugPrint(
            '🔐 LoginDialogsHandler: nothing to pop on root navigator',
          );
        }

        // Add a small delay to ensure dialog is closed and context is stable
        await Future.delayed(const Duration(milliseconds: 200));

        // Check if context is still valid before navigation
        if (context.mounted) {
          debugPrint('🔐 LoginDialogsHandler: navigating to NavBar');
          // Navigate to navBar and clear all previous routes (root-level app navigation)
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
      // Close loading dialog if present on root navigator
      try {
        final rootNav = Navigator.of(context, rootNavigator: true);
        if (rootNav.canPop()) {
          rootNav.pop();
        }
      } catch (_) {}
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
