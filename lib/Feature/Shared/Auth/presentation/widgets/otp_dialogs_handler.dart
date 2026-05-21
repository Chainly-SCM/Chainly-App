import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/otp_cubit/otp_cubit.dart';

class OtpDialogsHandler {
  static void handleOtpState(
    BuildContext context,
    OtpState state,
    String email,
  ) {
    if (state is OtpLoading) {
      showCustomDialog(
        context,
        title: "Loading",
        message: "Validating OTP...",
        isSuccess: true,
        onPressed: () => Navigator.pop(context),
      );
    } else if (state is OtpSuccess) {
      showCustomDialog(
        context,
        title: "Success",
        message: state.message,
        isSuccess: true,
        autoPopDialog: true,
        onPressed: () {
          Navigator.pushNamed(context, Routes.managerNavBar, arguments: email);
        },
      );
    } else if (state is OtpFailure) {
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
