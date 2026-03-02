// personal_info_fields.dart
import 'package:chainly/Feature/Shared/utils/custom_text_field.dart';
import 'package:chainly/core/helpers/exports.dart';

class PersonalInfoFields extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController fullNameController;
  final TextEditingController companyNameController;
  final TextEditingController? phoneController;
  final bool showCompany;
  final bool showPhone;

  const PersonalInfoFields({
    super.key,
    required this.emailController,
    required this.fullNameController,
    required this.companyNameController,
    this.phoneController,
    this.showCompany = true,
    this.showPhone = false,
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
        if (showPhone && phoneController != null) ...[
          CustomTextFormField(
            hintText: "Phone",
            prefixIcon: AppImages.phone,
            controller: phoneController!,
          ),
        ],
        if (showCompany) ...[
          CustomTextFormField(
            hintText: "Company Name",
            prefixIcon: AppImages.company,
            controller: companyNameController,
          ),
        ],
      ],
    );
  }
}
