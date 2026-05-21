// personal_info_form.dart
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/personal_info_fields.dart';
import 'package:flutter/material.dart';

class PersonalInfoForm extends StatefulWidget {
  final String role;
  final bool skipRoleStep;
  const PersonalInfoForm({
    super.key,
    required this.role,
    this.skipRoleStep = false,
  });

  @override
  State<PersonalInfoForm> createState() => _PersonalInfoFormState();
}

class _PersonalInfoFormState extends State<PersonalInfoForm> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController companyNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  Future<void> _navigateToNextStep() async {
    if (!_validateLocal()) return;

    final roleLower = widget.role.toLowerCase();

    if (roleLower == 'customer') {
      Navigator.pushNamed(
        context,
        Routes.signUpPassword,
        arguments: {
          'role': widget.role,
          'email': emailController.text.trim(),
          'fullName': fullNameController.text.trim(),
          'phone': phoneController.text.trim(),
          'skipRoleStep': widget.skipRoleStep,
        },
      );
      return;
    }

    Navigator.pushNamed(
      context,
      Routes.signUpLocation,
      arguments: {
        'role': widget.role,
        'email': emailController.text.trim(),
        'fullName': fullNameController.text.trim(),
        'companyName': companyNameController.text.trim(),
        'skipRoleStep': widget.skipRoleStep,
      },
    );
  }

  bool _validateLocal() {
    final email = emailController.text.trim();
    final fullName = fullNameController.text.trim();
    final company = companyNameController.text.trim();
    final phone = phoneController.text.trim();

    if (email.isEmpty) {
      showCustomDialog(
        context,
        title: 'Error',
        message: 'Please enter your email',
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }
    if (!RegExp(r"^[^@\s]+@[^@\s]+\.[^@\s]+$").hasMatch(email)) {
      showCustomDialog(
        context,
        title: 'Error',
        message: 'Please enter a valid email address',
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }
    if (fullName.isEmpty) {
      showCustomDialog(
        context,
        title: 'Error',
        message: 'Please enter your full name',
        isSuccess: false,
        onPressed: () => Navigator.pop(context),
      );
      return false;
    }

    if (widget.role.toLowerCase() == 'customer') {
      if (phone.isEmpty) {
        showCustomDialog(
          context,
          title: 'Error',
          message: 'Please enter your phone number',
          isSuccess: false,
          onPressed: () => Navigator.pop(context),
        );
        return false;
      }
    } else {
      if (company.isEmpty) {
        showCustomDialog(
          context,
          title: 'Error',
          message: 'Please enter your company name',
          isSuccess: false,
          onPressed: () => Navigator.pop(context),
        );
        return false;
      }
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isCustomer = widget.role.toLowerCase() == 'customer';

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          PersonalInfoFields(
            emailController: emailController,
            fullNameController: fullNameController,
            companyNameController: companyNameController,
            phoneController: phoneController,
            showCompany: !isCustomer,
            showPhone: isCustomer,
          ),
          const SizedBox(height: 16),
          CustomButton(
            text: isCustomer ? "Continue" : "Choose Location",
            imagePath: isCustomer ? null : AppImages.location,
            onPressed: _navigateToNextStep,
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    fullNameController.dispose();
    companyNameController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
