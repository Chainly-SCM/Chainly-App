import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppInfoCard extends StatelessWidget {
  final String cardValue;
  final String cardTitle;
  final String imagePath;
  final List<Widget> children;

  const AppInfoCard({
    super.key,
    required this.cardValue,
    required this.cardTitle,
    required this.imagePath,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  imagePath,
                  height: 20,
                  width: 20,
                  color: AppColors.black,
                ),
                const SizedBox(width: 8),
                Text(
                  cardTitle,
                  style: AppTextStyles.urbanist16Regular(
                    color: AppColors.black,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(children: children),
          ],
        ),
      ),
    );
  }
}

