import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

import '../Theme/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  CustomTextFormField({
    super.key,
    this.radio,
    this.hintText,
    this.prefixIcon,
    this.labelText,
    this.isObsecureText,
    this.controller,
    this.onChanged,
    this.validator,
    this.suffixIcon,
    this.hasSuffixIcon = false,
    this.hasPrefixIcon = true,
    this.fillcolor = AppColors.textFieldBackground,
  });

  final void Function(String value)? onChanged;
  double? radio;
  String? hintText;
  String? prefixIcon;
  Widget? suffixIcon;
  String? labelText;
  bool? isObsecureText;
  TextEditingController? controller;
  String? Function(String?)? validator;
  bool hasSuffixIcon;
  bool hasPrefixIcon;
  Color fillcolor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      child: TextFormField(
        onChanged: onChanged,
        validator: validator,
        controller: controller,
        obscureText: isObsecureText ?? false,
        cursorColor: AppColors.primary,

        decoration: InputDecoration(
          filled: true,
          fillColor: fillcolor,
          hintText: hintText,
          labelText: labelText,
          labelStyle: AppTextStyles.urbanist16Regular(color: AppColors.grey),
          hintStyle: AppTextStyles.urbanist16Regular(color: AppColors.grey),
          prefixIcon: hasPrefixIcon && prefixIcon != null
              ? Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Image.asset(
                    prefixIcon!,
                    width: 24,
                    height: 24,
                    color: Colors.grey[600],
                  ),
                )
              : null,

          suffixIcon: (hasSuffixIcon || suffixIcon != null) ? suffixIcon : null,

          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: AppColors.textFieldBackground),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: AppColors.primary, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: AppColors.red, width: 1.5),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: AppColors.red, width: 1.5),
          ),
          //fillColor: AppColors.white,
        ),
      ),
    );
  }
}
