import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/custom_text_field.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/core/config/routes/routes.dart';
// Role selection moved to a separate screen: SelectRoleScreen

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
  bool _rememberMe = false;

  void _onLoginPressed(BuildContext context) {
    final email = widget.emailController.text.trim();
    final password = widget.passwordController.text.trim();

    if (email.isNotEmpty && password.isNotEmpty) {
      // Save selected role to cache so post-login navigation can read it
      // Read selected role from cache (selected on the pre-login screen).
      final roleFromCache = CacheHelper.getString(key: CacheConstants.userRole);
      final isCustomer =
          (roleFromCache != null && roleFromCache.toLowerCase() == 'customer');

      context.read<LoginCubit>().login(
        email,
        password,
        rememberMe: _rememberMe,
        isCustomer: isCustomer,
      );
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
        verticalSpace(12),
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

        RememberMeRow(
          value: _rememberMe,
          onChanged: (v) => setState(() => _rememberMe = v),
        ),
        verticalSpace(20),
        //row to check if he is customer or manager
        // Role selection is handled on a separate screen before login.
        const SizedBox.shrink(),

        /// Login button
        CustomButton(
          text: "Continue",
          onPressed: () => _onLoginPressed(context),
        ),
        verticalSpace(20),

        /// Divider
        Row(
          children: [
            const Expanded(child: Divider(color: Colors.grey, thickness: 1)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                'OR',
                style: AppTextStyles.urbanist16Regular(color: AppColors.grey),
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

        /// Sign Up navigation (use cached role if available)
        Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: CustomAuthText(
            normalText: "Don't have an account?",
            actionText: "Create an account",
            onActionTap: () {
              final roleFromCache = CacheHelper.getString(
                key: CacheConstants.userRole,
              );

              if (roleFromCache == null || roleFromCache.isEmpty) {
                // Fallback to the old role-selection screen if nothing in cache
                Navigator.pushNamed(context, Routes.signUpRole);
                return;
              }

              final roleLower = roleFromCache.toLowerCase();

              if (roleLower == 'customer') {
                Navigator.pushNamed(
                  context,
                  Routes.registerCustomer,
                  arguments: {'skipRoleStep': true},
                );
              } else {
                Navigator.pushNamed(
                  context,
                  Routes.signUpPersonalInfo,
                  arguments: {'role': roleFromCache, 'skipRoleStep': true},
                );
              }
            },
          ),
        ),
      ],
    );
  }
}
