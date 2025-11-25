part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class SignUpEmailConfirmationScreen extends StatefulWidget {
  final String email;
  final bool skipRoleStep;

  const SignUpEmailConfirmationScreen({
    super.key,
    required this.email,
    this.skipRoleStep = false,
  });

  @override
  State<SignUpEmailConfirmationScreen> createState() =>
      _SignUpEmailConfirmationScreenState();
}

class _SignUpEmailConfirmationScreenState
    extends State<SignUpEmailConfirmationScreen> {
  String? otpCode;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
                centeredCupertinoLoader(color: AppColors.white, size: 30),
          );
        } else if (state is OtpSuccess) {
          if (Navigator.canPop(context)) Navigator.pop(context);
          showCustomDialog(
            context,
            title: "Success",
            message: state.message,
            isSuccess: true,
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.login,
                (route) => false,
              );
            },
          );
        } else if (state is OtpFailure) {
          if (Navigator.canPop(context)) Navigator.pop(context);
          showCustomDialog(
            context,
            title: "Error",
            message: state.error,
            isSuccess: false,
            onPressed: () => Navigator.pop(context),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 30),
                IconButton(
                  alignment: Alignment.centerLeft,
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: const Text("Sign Up", style: AppTextStyles.Title),
                  ),
                ),
                const SizedBox(height: 20),

                CustomStepper(
                  currentStep: 3,
                  showRoleStep: !widget.skipRoleStep,
                ),
                const SizedBox(height: 30),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Email Confirmation:",
                          style: AppTextStyles.SignUpSubtitle,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "We've sent a message with an activation code to your email ${widget.email}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 24),

                        Center(
                          child: OtpInputField(
                            onCompleted: (pin) {
                              setState(() {
                                otpCode = pin;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 30),

                        CustomButton(
                          text: "Continue",
                          onPressed: () {
                            if (otpCode != null && otpCode!.length == 6) {
                              final otpRequest = OtpRequest(
                                email: widget.email,
                                otp: otpCode!,
                              );
                              context.read<OtpCubit>().validateOtp(otpRequest);
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please enter the full OTP code.',
                                  ),
                                ),
                              );
                            }
                          },
                        ),

                        const SizedBox(height: 12),

                        // ---- Resend ----
                        Center(
                          child: RichText(
                            text: TextSpan(
                              text: "Didn’t receive OTP? ",
                              style: AppTextStyles.Subtitle,
                              children: [
                                TextSpan(
                                  text: "Re-send Code",
                                  style: AppTextStyles.Subtitle.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {},
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
