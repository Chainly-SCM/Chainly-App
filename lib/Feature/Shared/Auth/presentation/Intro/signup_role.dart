//part of 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/core/config/routes/routes.dart';

class SignUpRoleScreen extends StatefulWidget {
  const SignUpRoleScreen({super.key});

  @override
  State<SignUpRoleScreen> createState() => _SignUpRoleScreenState();
}

class _SignUpRoleScreenState extends State<SignUpRoleScreen> {
  int activeStep = 0;
  final int totalSteps = 4;
  String? selectedRole;

  void _onRoleSelected(String role) {
    setState(() {
      selectedRole = role;
    });
  }

  void _onContinue() {
    if (selectedRole != null && activeStep < totalSteps - 1) {
      // If user chose Customer, go to the customer-specific registration
      if (selectedRole == 'Customer') {
        Navigator.pushNamed(context, Routes.registerCustomer);
        return;
      }

      setState(() {
        activeStep++;
      });
      Navigator.pushNamed(
        context,
        Routes.signUpPersonalInfo,
        arguments: selectedRole,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 100),
          const SignUpHeader(),
          const SizedBox(height: 20),
          const CustomStepper(currentStep: 0),
          const SizedBox(height: 20),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Your Role:", style: AppTextStyles.SignUpSubtitle),
                  const SizedBox(height: 16),

                  RoleOption(
                    role: "Manager",
                    iconPath: AppImages.manager,
                    isSelected: selectedRole == "Manager",
                    onTap: () => _onRoleSelected("Manager"),
                  ),
                  const SizedBox(height: 12),
                  RoleOption(
                    role: "Customer",
                    iconPath: AppImages.customer,
                    isSelected: selectedRole == "Customer",
                    onTap: () => _onRoleSelected("Customer"),
                  ),

                  const SizedBox(height: 30),

                  // Spacer to push content to the bottom
                  CustomButton(text: "Continue", onPressed: _onContinue),
                  const SizedBox(height: 20),
                  CustomAuthText(
                    normalText: "Already have an account?",
                    actionText: "Login",
                    onActionTap: () {
                      Navigator.pushNamed(context, Routes.login);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
