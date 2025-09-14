import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';
import '../widgets/login_form.dart';
import '../widgets/login_dialogs_handler.dart';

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
      listener:
          (context, state) =>
              LoginDialogsHandler.handleLoginState(context, state),
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.background,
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
                    const Text('Login', style: AppTextStyles.Title),
                    const SizedBox(height: 8),
                    const Text('Welcome back!', style: AppTextStyles.Subtitle),
                    const SizedBox(height: 40),
                    LoginForm(
                      emailController: emailController,
                      passwordController: passwordController,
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
