import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class InfoField extends StatelessWidget {
  final String text;
  final IconData? icon;
  final String? image;
  final Color? imageColor;

  const InfoField({
    super.key,
    required this.text,
    this.icon,
    this.image,
    this.imageColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          if (image != null) ...[
            Image.asset(
              image!,
              width: 18,
              height: 18,
              fit: BoxFit.contain,
              color: imageColor ?? Colors.grey.shade600,
            ),
            const SizedBox(width: 8),
          ] else if (icon != null) ...[
            Icon(icon, size: 18, color: Colors.grey),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body3(color: AppColors.black400),
            ),
          ),
        ],
      ),
    );
  }
}
