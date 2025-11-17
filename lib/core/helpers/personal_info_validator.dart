// personal_info_validator.dart
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/show_custom_dialog.dart';

class PersonalInfoValidator {
  static bool validate({
    required BuildContext context,
    required String email,
    required String fullName,
    required String companyName,
  }) {
    if (email.isEmpty) {
      _showError(context, "Please enter your email");
      return false;
    }
    if (!EmailValidator.validate(email)) {
      _showError(context, "Please enter a valid email address");
      return false;
    }
    if (fullName.isEmpty) {
      _showError(context, "Please enter your full name");
      return false;
    }
    if (companyName.isEmpty) {
      _showError(context, "Please enter your company name");
      return false;
    }
    return true;
  }

  static void _showError(BuildContext context, String message) {
    showCustomDialog(
      context,
      title: "Error",
      message: message,
      isSuccess: false,
      onPressed: () => Navigator.pop(context),
    );
  }
}
