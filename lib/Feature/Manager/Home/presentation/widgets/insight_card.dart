import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/utils/animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class InsightCard extends StatelessWidget {
  final Color color;
  final String imagePath;
  final String value;
  final String label;
  final int? index; // For stagger animation
  final Duration? animationDelay;

  const InsightCard({
    super.key,
    required this.color,
    required this.imagePath,
    required this.value,
    required this.label,
    this.index,
    this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final delay =
        animationDelay ??
        (index != null
            ? AppAnimations.gridStaggerDelay * index!
            : Duration.zero);

    return AnimatedTap(
      scaleDown: 0.97,
      child:
          Container(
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
                        )
                        .animate(delay: delay)
                        .fadeIn(duration: AppAnimations.normal)
                        .scale(
                          begin: const Offset(0.5, 0.5),
                          end: const Offset(1, 1),
                          curve: AppAnimations.snappyCurve,
                        ),
                    const SizedBox(height: 10),
                    Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Animated counter for the value
                            TweenAnimationBuilder<int>(
                              tween: IntTween(
                                begin: 0,
                                end: int.tryParse(value) ?? 0,
                              ),
                              duration: AppAnimations.slow,
                              curve: AppAnimations.defaultCurve,
                              builder: (context, animatedValue, child) {
                                // If value is not a number, just show it directly
                                final displayValue = int.tryParse(value) != null
                                    ? '$animatedValue'
                                    : value;
                                return Text(
                                  displayValue,
                                  style: AppTextStyles.body1Medium(
                                    color: AppColors.black500,
                                  ),
                                );
                              },
                            ),
                            Text(
                                  label,
                                  style: AppTextStyles.fontTagline(
                                    color: AppColors.black600,
                                  ),
                                )
                                .animate(delay: delay + 100.ms)
                                .fadeIn(duration: AppAnimations.fast),
                          ],
                        )
                        .animate(delay: delay + 50.ms)
                        .fadeIn(duration: AppAnimations.normal)
                        .slideY(begin: 0.2, end: 0),
                  ],
                ),
              )
              .animate(delay: delay)
              .fadeIn(duration: AppAnimations.normal)
              .scale(
                begin: const Offset(0.9, 0.9),
                end: const Offset(1, 1),
                curve: AppAnimations.defaultCurve,
              ),
    );
  }
}
