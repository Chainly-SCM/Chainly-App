import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:flutter/material.dart';

class NotesField extends StatelessWidget {
  final Function(String) onChanged;

  const NotesField({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      cursorColor: AppColors.primary,
      onChanged: onChanged,
      decoration: InputDecoration(
        
        hintText: "Any notes?",
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Image.asset(AppImages.notes, width: 24, height: 24),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 16),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }
}
