part of '../../auth_imports.dart';

class ForgetPasswordScreen extends StatefulWidget {
  final String? initialEmail;

  const ForgetPasswordScreen({super.key, this.initialEmail});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  late final TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    // If an initial email was provided (via route arguments), prefill the controller
    emailController = TextEditingController(text: widget.initialEmail ?? '');
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: BlocConsumer<ForgetPasswordCubit, ForgetPasswordState>(
            listener: (context, state) =>
                DialogsHandler.handleForgetPasswordState(
                  context,
                  state,
                  emailController.text.trim(),
                ),
            builder: (context, state) {
              return ForgetPasswordForm(emailController: emailController);
            },
          ),
        ),
      ),
    );
  }
}
