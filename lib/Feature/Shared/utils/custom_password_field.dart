import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/utils/custom_text_field.dart';
import 'package:flutter/material.dart';

/// A password text field with a visibility toggle that wraps
/// the project's `CustomTextFormField`.
class CustomPasswordField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? prefixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool initialObscure;
  final String? serverErrorText;

  const CustomPasswordField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon = AppImages.lock,
    this.validator,
    this.onChanged,
    this.initialObscure = true,
    this.serverErrorText,
  });

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.initialObscure;
  }

  void _toggle() => setState(() => _isObscure = !_isObscure);

  @override
  Widget build(BuildContext context) {
    return CustomTextFormField(
      controller: widget.controller,
      hintText: widget.hintText,
      labelText: widget.labelText,
      prefixIcon: widget.prefixIcon,
      isObsecureText: _isObscure,
      onChanged: widget.onChanged,
      validator: widget.validator,
      serverErrorText: widget.serverErrorText,
      hasSuffixIcon: true,
      suffixIcon: IconButton(
        icon: Icon(
          _isObscure ? Icons.visibility_off : Icons.visibility,
          color: Colors.grey[600],
        ),
        onPressed: _toggle,
      ),
    );
  }
}
