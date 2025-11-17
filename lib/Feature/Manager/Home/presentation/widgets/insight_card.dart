import 'package:chainly/Core/Theme/app_text_styles.dart';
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
      height: 110,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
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
          const Spacer(),
          Text(value, style: AppTextStyles.urbanist20Bold(color: Colors.black)),
          Text(
            label,
            style: AppTextStyles.urbanist12Regular(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
