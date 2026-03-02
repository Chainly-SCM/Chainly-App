import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class InfoButton extends StatelessWidget {
  final String text;
  final String imagePath;
  final void Function()? onTap;

  const InfoButton({
    super.key,
    required this.text,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xffF6F6F6),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(
              imagePath,
              height: 20,
              width: 20,
              color: AppColors.black,
            ),
            const SizedBox(width: 8),
            Text(
              text,
              style: AppTextStyles.urbanist16Regular(color: AppColors.black),
            ),
          ],
        ),
      ),
    );
  }
}
