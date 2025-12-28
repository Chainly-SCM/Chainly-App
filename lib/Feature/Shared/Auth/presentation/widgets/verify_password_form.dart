import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/otp/otp_request.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:pinput/pinput.dart';

class VerifyPasswordForm extends StatelessWidget {
  final String email;
  final TextEditingController otpController;

  const VerifyPasswordForm({
    super.key,
    required this.email,
    required this.otpController,
  });

  void _onContinuePressed(BuildContext context) {
    final otp = otpController.text.trim();
    if (otp.isNotEmpty) {
      final request = OtpRequest(email: email, otp: otp);
      context.read<OtpCubit>().validateOtp(request);
    } else {
      showCustomDialog(
        context,
        title: "Validation",
        message: "OTP cannot be empty",
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),
          const Text("OTP", style: AppTextStyles.Title),
          const SizedBox(height: 8),
          const Text(
            "Enter code sent to your email",
            style: AppTextStyles.Subtitle,
          ),
          const SizedBox(height: 40),

          // OTP input
          Pinput(
            length: 6,
            controller: otpController,
            defaultPinTheme: PinTheme(
              width: 60,
              height: 60,
              textStyle: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),

          const SizedBox(height: 30),

          // Continue button
          CustomButton(
            text: "Continue",
            onPressed: () => _onContinuePressed(context),
          ),

          const SizedBox(height: 20),

          Center(
            child: TextButton(
              onPressed: () {
                context.read<ForgetPasswordCubit>().forgetPassword(email);
              },
              child: const Text(
                "Didn’t receive OTP? Re-send Code",
                style: TextStyle(color: Colors.teal),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
