import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Auth/data/models/Signup/sign_up_request_model.dart';
import 'package:chainly/feature/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/feature/Auth/presentation/widgets/password_filelds.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';

class SignUpPasswordScreen extends StatefulWidget {
  final String role;
  final String fullName;
  final String email;
  final String companyName;
  final double locationLatitude;
  final double locationLongitude;

  const SignUpPasswordScreen({
    super.key,
    this.role = "Manager",
    required this.fullName,
    required this.email,
    required this.companyName,
    required this.locationLatitude,
    required this.locationLongitude,
  });

  @override
  State<SignUpPasswordScreen> createState() => _SignUpPasswordScreenState();
}

class _SignUpPasswordScreenState extends State<SignUpPasswordScreen> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isObscureText = true;

  bool _validateInputs() {
    if (passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      showCustomDialog(
        context,
        title: "Error",
        message: "Please fill in all fields",
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }

    if (passwordController.text != confirmPasswordController.text) {
      showCustomDialog(
        context,
        title: "Error",
        message: "Passwords do not match",
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }

    if (passwordController.text.length < 6) {
      showCustomDialog(
        context,
        title: "Error",
        message: "Password must be at least 6 characters",
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }

    return true;
  }

  void _register() {
    if (_validateInputs()) {
      context.read<SignUpCubit>().register(
        SignUpRequest(
          fullName: widget.fullName,
          email: widget.email,
          password: passwordController.text,
          confirmPassword: confirmPasswordController.text,
          companyName: widget.companyName,
          locationLatitude: widget.locationLatitude,
          locationLongitude: widget.locationLongitude,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const SignUpHeader(),
          const SizedBox(height: 20),
          const CustomStepper(currentStep: 2),
          const SizedBox(height: 30),

          Expanded(
            child: BlocConsumer<SignUpCubit, SignUpState>(
              listener: (context, state) {
                if (state is SignUpLoading) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder:
                        (_) => const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                  );
                } else if (state is SignUpSuccess) {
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
                        Routes.signUpConfirmation,
                        (route) => false,
                        arguments: state.email,
                      );
                    },
                  );
                } else if (state is SignUpFailure) {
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
                return SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Password:",
                        style: AppTextStyles.SignUpSubtitle,
                      ),
                      const SizedBox(height: 16),

                      PasswordFields(
                        passwordController: passwordController,
                        confirmPasswordController: confirmPasswordController,
                        isObscureText: isObscureText,
                        onToggleObscure: () {
                          setState(() {
                            isObscureText = !isObscureText;
                          });
                        },
                      ),

                      const SizedBox(height: 40),

                      CustomButton(text: "Continue", onPressed: _register),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }
}
