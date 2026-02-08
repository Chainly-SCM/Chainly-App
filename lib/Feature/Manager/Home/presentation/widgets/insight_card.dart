import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class InsightCard extends StatelessWidget {
  final Color color;
  final String imagePath;
  final String value;
  final String label;

  const InsightCard({
    super.key,
    required this.color,
    required this.imagePath,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 120),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            padding: const EdgeInsets.all(8),
            child: Image.asset(
              imagePath,
              width: 20,
              height: 20,
              fit: BoxFit.contain,
              color: color,
            ),
          ),
          const SizedBox(height: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTextStyles.body1Medium(color: AppColors.black500),
              ),
              Text(
                label,
                style: AppTextStyles.fontTagline(color: AppColors.black600),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
