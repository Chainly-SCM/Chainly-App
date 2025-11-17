
part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              const Text('OTP', style: AppTextStyles.Title),
              const SizedBox(height: 8),
              const Text(
                'Enter code sent to your email',
                style: AppTextStyles.Subtitle,
              ),
              const SizedBox(height: 40),

              const Center(child: OtpInputField()),
              const SizedBox(height: 40),
              CustomButton(text: "Continue", onPressed: () {}),
              const SizedBox(height: 16),

              CustomAuthText(
                normalText: "Didn’t receive OTP?",
                actionText: "Re-send Code",
                onActionTap: () {},
              ),
              const Spacer(),
              const SizedBox(height: 150),

              Center(
                child: Text.rich(
                  TextSpan(
                    text: "By clicking create account you agree to\n",
                    style: const TextStyle(color: Colors.grey),
                    children: [
                      TextSpan(
                        text: "Our Terms Of Use",
                        style: const TextStyle(
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      const TextSpan(text: " and "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: const TextStyle(
                          color: AppColors.primary,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
