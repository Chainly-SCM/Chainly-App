// personal_info_validator.dart
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';

class PersonalInfoValidator {
  static bool validate({
    required BuildContext context,
    required String email,
    required String fullName,
    String? companyName,
    String? phone,
    bool requireCompany = true,
    bool requirePhone = false,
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
    if (requireCompany && (companyName == null || companyName.isEmpty)) {
      _showError(context, "Please enter your company name");
      return false;
    }
    if (requirePhone && (phone == null || phone.isEmpty)) {
      _showError(context, "Please enter your phone number");
      return false;
    }
    return true;
  }

  /// Convenience validator that decides which fields are required based on role.
  /// Use this to validate personal info when you have a role string (e.g. 'customer' or 'manager').
  static bool validateForRole({
    required BuildContext context,
    required String role,
    required String email,
    required String fullName,
    String? companyName,
    String? phone,
  }) {
    final isCustomer = role.toLowerCase() == 'customer';
    return validate(
      context: context,
      email: email,
      fullName: fullName,
      companyName: companyName,
      phone: phone,
      requireCompany: !isCustomer,
      requirePhone: isCustomer,
    );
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
