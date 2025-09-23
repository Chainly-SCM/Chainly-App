import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/routes/routes.dart';

class LoginForm extends StatefulWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isObscure = true;

  void _onLoginPressed(BuildContext context) {
    final email = widget.emailController.text.trim();
    final password = widget.passwordController.text.trim();

    if (email.isNotEmpty && password.isNotEmpty) {
      context.read<LoginCubit>().login(email, password);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// Email
        CustomTextFormField(
          hintText: 'Email',
          prefixIcon: AppImages.email,
          controller: widget.emailController,
        ),
        const SizedBox(height: 12),

        /// Password مع أيقونة العين
        CustomTextFormField(
          hintText: 'Password',
          prefixIcon: AppImages.lock,
          isObsecureText: _isObscure,
          controller: widget.passwordController,
          suffixIcon: IconButton(
            icon: Icon(
              _isObscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey[600],
            ),
            onPressed: () {
              setState(() => _isObscure = !_isObscure);
            },
          ),
        ),
        const SizedBox(height: 12),

        const RememberMeRow(),
        const SizedBox(height: 20),

        /// Login button
        CustomButton(
          text: "Continue",
          onPressed: () => _onLoginPressed(context),
        ),
        const SizedBox(height: 20),

        /// Divider
        Row(
          children: [
            const Expanded(child: Divider(color: Colors.grey, thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'OR',
                style: AppTextStyles.dividerText(Colors.grey[600]),
              ),
            ),
            const Expanded(child: Divider(color: Colors.grey, thickness: 1)),
          ],
        ),
        verticalSpace(10),

        // /// Google
        // CustomButton(
        //   imagePath: AppImages.gmailFilled,
        //   text: "Continue with Google",
        //   onPressed: () {},
        //   isOutlined: true,
        // ),
        // const SizedBox(height: 16),

        // /// Apple
        // CustomButton(
        //   imagePath: AppImages.appleFilled,
        //   text: "Continue with Apple",
        //   onPressed: () {},
        //   isOutlined: true,
        // ),
        // const SizedBox(height: 30),

        /// Sign Up navigation
        Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: CustomAuthText(
            normalText: "Don't have an account?",
            actionText: "Create an account",
            onActionTap: () {
              Navigator.pushNamed(
                context,
                Routes.signUpRole,
                arguments: "Manager",
              );
            },
          ),
        ),
      ],
    );
  }
}
