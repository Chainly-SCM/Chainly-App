// personal_info_form.dart
part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class PersonalInfoForm extends StatefulWidget {
  final String role;
  const PersonalInfoForm({super.key, required this.role});

  @override
  State<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends State<PersonalInfoForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();

  Future<void> _navigateToLocationScreen() async {
    if (!PersonalInfoValidator.validate(
      context: context,
      email: emailController.text,
      fullName: fullNameController.text,
      companyName: companyNameController.text,
    )) {
      return;
    }

    Navigator.pushNamed(
      context,
      Routes.signUpLocation,
      arguments: {
        'role': widget.role,
        'email': emailController.text,
        'fullName': fullNameController.text,
        'companyName': companyNameController.text,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          children: [
            PersonalInfoFields(
              emailController: emailController,
              fullNameController: fullNameController,
              companyNameController: companyNameController,
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: "Choose Location",
              imagePath: AppImages.location,
              onPressed: _navigateToLocationScreen,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    fullNameController.dispose();
    companyNameController.dispose();
    super.dispose();
  }
}
