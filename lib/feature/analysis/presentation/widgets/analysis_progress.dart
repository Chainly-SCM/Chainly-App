import 'package:chainly/core/helpers/exports.dart';
import 'package:flutter/material.dart';

class AnalysisProgress extends StatelessWidget {
  final double progress; 
  final String stage;

  const AnalysisProgress({
    super.key,
    required this.progress,
    required this.stage,
  });

  double get normalizedProgress => (progress / 100).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: normalizedProgress),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, child) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: CircularProgressIndicator(
                        value: value, // القيمة المتحركة
                        strokeWidth: 8,
                        backgroundColor: Colors.grey.shade200,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primary,
                        ),
                      ),
                    ),
                    Container(
                      width: 90,
                      height: 90,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Image.asset(
                          AppImages.progress,
                          width: 40,
                          height: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            Text(
              "Analysing your video....",
              style: AppTextStyles.urbanist14Regular(color: AppColors.primary),
            ),

            const SizedBox(height: 8),
            Text(
              "Progress: ${progress.toStringAsFixed(0)}%",
              style: AppTextStyles.urbanist14Regular(color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
