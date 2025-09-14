import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../auth_imports.dart';

class ForgetPasswordForm extends StatelessWidget {
  final TextEditingController emailController;

  const ForgetPasswordForm({super.key, required this.emailController});

  void _onContinuePressed(BuildContext context) {
    final email = emailController.text.trim();
    if (email.isNotEmpty) {
      context.read<ForgetPasswordCubit>().forgetPassword(email);
    } else {
      showCustomDialog(
        context,
        title: "Validation",
        message: "Email cannot be empty",
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        const Text('Forget Password', style: AppTextStyles.Title),
        const SizedBox(height: 8),
        const Text(
          'Please enter your email to send reset code',
          style: AppTextStyles.Subtitle,
        ),
        const SizedBox(height: 40),
        CustomTextFormField(
          hintText: "Email",
          prefixIcon: AppImages.email,
          controller: emailController,
        ),
        const SizedBox(height: 30),
        CustomButton(
          text: "Continue",
          onPressed: () => _onContinuePressed(context),
        ),
        const Spacer(),
      ],
    );
  }
}
