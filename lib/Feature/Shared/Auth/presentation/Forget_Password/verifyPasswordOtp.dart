import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import '../widgets/verify_password_form.dart';
import '../widgets/otp_dialogs_handler.dart';

class VerifyPasswordOtp extends StatefulWidget {
  final String email;
  const VerifyPasswordOtp({super.key, required this.email});

  @override
  State<VerifyPasswordOtp> createState() => _VerifyPasswordOtpState();
}

class _VerifyPasswordOtpState extends State<VerifyPasswordOtp> {
  late final TextEditingController otpController;

  @override
  void initState() {
    super.initState();
    otpController = TextEditingController();
  }

  @override
  void dispose() {
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: BlocConsumer<OtpCubit, OtpState>(
          listener:
              (context, state) => OtpDialogsHandler.handleOtpState(
                context,
                state,
                widget.email,
              ),
          builder: (context, state) {
            return VerifyPasswordForm(
              email: widget.email,
              otpController: otpController,
            );
          },
        ),
      ),
    );
  }
}
