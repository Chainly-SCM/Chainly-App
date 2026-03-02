import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/utils/custom_text_field.dart';
import 'package:flutter/material.dart';

class PasswordFields extends StatelessWidget {
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final bool isObscureText;
  final VoidCallback onToggleObscure;

  const PasswordFields({
    super.key,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.isObscureText,
    required this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomTextFormField(
          hintText: "Password",
          prefixIcon: AppImages.lock,
          isObsecureText: isObscureText,
          controller: passwordController,
          hasSuffixIcon: true,
          suffixIcon: GestureDetector(
            onTap: onToggleObscure,
            child: Icon(
              isObscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
          ),
        ),
        const SizedBox(height: 16),
        CustomTextFormField(
          hintText: "Confirm Password",
          prefixIcon: AppImages.lock,
          isObsecureText: isObscureText,
          controller: confirmPasswordController,
          hasSuffixIcon: true, // ضروري
          suffixIcon: GestureDetector(
            onTap: onToggleObscure,
            child: Icon(
              isObscureText ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
          ),
        ),
      ],
    );
  }
}
