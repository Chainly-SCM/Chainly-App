
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';

import '../widgets/login_dialogs_handler.dart';
import '../widgets/login_form.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    // If user role not selected yet, show pre-login role selection screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final role = CacheHelper.getString(key: CacheConstants.userRole);
      if (role == null) {
        Navigator.pushNamed(context, Routes.selectRole);
      }
    });
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) =>
          LoginDialogsHandler.handleLoginState(context, state),
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 60.0,
              ),
              child: Center(
                child: ListView(
                  children: [
                    const SizedBox(height: 20),
                    const Text('Login', style: AppTextStyles.Title)
                        .animate()
                        .fadeIn(duration: AppAnimations.normal)
                        .slideY(
                          begin: -0.3,
                          end: 0,
                          duration: AppAnimations.normal,
                          curve: AppAnimations.defaultCurve,
                        ),
                    const SizedBox(height: 8),
                    const Text('Welcome back!', style: AppTextStyles.Subtitle)
                        .animate(delay: 100.ms)
                        .fadeIn(duration: AppAnimations.normal)
                        .slideY(
                          begin: -0.2,
                          end: 0,
                          duration: AppAnimations.normal,
                          curve: AppAnimations.defaultCurve,
                        ),
                    const SizedBox(height: 40),
                    LoginForm(
                          emailController: emailController,
                          passwordController: passwordController,
                        )
                        .animate(delay: 200.ms)
                        .fadeIn(duration: AppAnimations.medium)
                        .slideY(
                          begin: 0.1,
                          end: 0,
                          duration: AppAnimations.medium,
                          curve: AppAnimations.defaultCurve,
                        ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
