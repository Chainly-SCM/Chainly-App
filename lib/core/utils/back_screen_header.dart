import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/utils/animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class BackScreenHeader extends StatelessWidget {
  final String text;
  final String? iconPath;
  final Function()? ontap;
  const BackScreenHeader(
    BuildContext context, {
    super.key,
    required this.text,
    this.iconPath,
    this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AnimatedTap(
              onTap: () => Navigator.pop(context),
              scaleDown: 0.9,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.black50,
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.all(8),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                  size: 22,
                ),
              ),
            )
            .animate()
            .fadeIn(duration: AppAnimations.normal)
            .slideX(
              begin: -0.3,
              end: 0,
              duration: AppAnimations.normal,
              curve: AppAnimations.defaultCurve,
            ),
        const SizedBox(width: 16),
        Text(text, style: AppTextStyles.body1())
            .animate(delay: 50.ms)
            .fadeIn(duration: AppAnimations.normal)
            .slideX(
              begin: -0.2,
              end: 0,
              duration: AppAnimations.normal,
              curve: AppAnimations.defaultCurve,
            ),

        if (iconPath != null && ontap != null) ...[
          const Spacer(),
          AnimatedTap(
                onTap: ontap,
                scaleDown: 0.9,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.black50,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.all(8),
                  child: Image.asset(
                    iconPath!,
                    width: 20,
                    height: 20,
                    color: AppColors.black,
                  ),
                ),
              )
              .animate(delay: 100.ms)
              .fadeIn(duration: AppAnimations.normal)
              .scale(
                begin: const Offset(0.8, 0.8),
                end: const Offset(1, 1),
                curve: AppAnimations.snappyCurve,
              ),
        ],
      ],
    );
  }
}
