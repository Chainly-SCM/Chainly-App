// personal_info_form.dart
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:chainly/Core/helpers/personal_info_validator.dart';
import 'package:chainly/Feature/Customer/Home/Presentation/Screens/home_screen.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/personal_info_fields.dart';
import 'package:flutter/material.dart';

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

    // If user chose Customer role, finish signup here and navigate to CustomerHome.
    if (widget.role.toLowerCase() == 'customer') {
      // Clear navigation stack and go to customer home
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const CustomerHomeScreen()),
        (route) => false,
      );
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
