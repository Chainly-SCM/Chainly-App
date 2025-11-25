part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class SignUpPersonalInfoScreen extends StatelessWidget {
  final String role;
  final bool skipRoleStep;

  const SignUpPersonalInfoScreen({
    super.key,
    required this.role,
    this.skipRoleStep = false,
  });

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

          // Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text("Sign Up", style: AppTextStyles.Title),
            ),
          ),
          const SizedBox(height: 20),

          // Custom Stepper
          CustomStepper(currentStep: 1, showRoleStep: !skipRoleStep),

          const SizedBox(height: 30),

          // Form
          Expanded(
            child: PersonalInfoForm(role: role, skipRoleStep: skipRoleStep),
          ),
        ],
      ),
    );
  }
}
