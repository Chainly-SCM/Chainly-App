import 'package:chainly/feature/Auth/auth_imports.dart';
import '../../../../core/helpers/exports.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 60),
              const Text(
                "Welcome to\nChainly",
                style: AppTextStyles.welcomeTitle,
              ),
              const SizedBox(height: 40),

              CustomButton(
                imagePath: AppImages.google,
                text: "Continue with Google",
                onPressed: () {},
                isOutlined: false,
              ),
              const SizedBox(height: 16),
              CustomButton(
                imagePath: AppImages.apple,
                text: "Continue with Apple",
                onPressed: () {},
                isOutlined: false,
              ),
              const SizedBox(height: 16),
              CustomButton(
                imagePath: AppImages.facebook,
                text: "Continue with Facebook",
                onPressed: () {},
                isOutlined: false,
              ),

              const SizedBox(height: 32),

              Row(
                children: const [
                  Expanded(child: Divider(thickness: 1)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("OR"),
                  ),
                  Expanded(child: Divider(thickness: 1)),
                ],
              ),

              const SizedBox(height: 32),

              CustomButton(
                imagePath: AppImages.gmailFilled,
                text: "Continue with Email",
                isOutlined: true,
                onPressed: () {
                  Navigator.pushNamed(context, Routes.login);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
