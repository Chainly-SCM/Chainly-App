// personal_info_fields.dart
import 'package:flutter/material.dart';
import '../../../../core/utils/custom_text_field.dart';
import '../../../../core/helpers/exports.dart';

class PersonalInfoFields extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController fullNameController;
  final TextEditingController companyNameController;

  const PersonalInfoFields({
    super.key,
    required this.emailController,
    required this.fullNameController,
    required this.companyNameController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Personal Information:",
          style: AppTextStyles.SignUpSubtitle,
        ),
        const SizedBox(height: 16),
        CustomTextFormField(
          hintText: "Email",
          controller: emailController,
          prefixIcon: AppImages.email,
        ),
        const SizedBox(height: 16),
        CustomTextFormField(
          hintText: "Full Name",
          prefixIcon: AppImages.name,
          controller: fullNameController,
        ),
        const SizedBox(height: 16),
        CustomTextFormField(
          hintText: "Company Name",
          prefixIcon: AppImages.company,
          controller: companyNameController,
        ),
      ],
    );
  }
}
