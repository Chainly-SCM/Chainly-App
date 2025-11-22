import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/exports.dart';

class CustomerNavItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomerNavItem({
    super.key,
    required this.imagePath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 72,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: isSelected
            ? BoxDecoration(
                color: const Color(0xFFDAF1EE),
                borderRadius: BorderRadius.circular(12),
              )
            : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              width: 26,
              height: 26,
              color: isSelected
                  ? AppColors.iconSelected
                  : AppColors.iconUnselected,
            ),
            const SizedBox(height: 6),
            Text(
              label.length > 8 ? '${label.substring(0, 8)}...' : label,
              style: TextStyle(
                fontSize: 10,
                color: isSelected
                    ? AppColors.iconSelected
                    : AppColors.iconUnselected,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
