import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final String cardValue1;
  final String cardValue2;
  final String? cardValue3;

  final String cardTitle;
  final String imagePath;

  const InfoCard({
    super.key,
    required this.cardValue1,
    required this.cardValue2,
    required this.cardTitle,
    this.cardValue3,
    required this.imagePath,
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
            verticalSpace(11),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(cardValue1, style: AppTextStyles.urbanist14Regular()),
            ),
            verticalSpace(11),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(cardValue2, style: AppTextStyles.urbanist14Regular()),
            ),
            if (cardValue3 != null) ...[
              verticalSpace(11),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  cardValue3!,
                  style: AppTextStyles.urbanist14Regular(),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
