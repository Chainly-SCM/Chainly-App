import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/Feature/Shared/utils/info_field.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/utils/app_info_card.dart';
import 'package:chainly/Feature/Shared/utils/custom_tile.dart';
import 'package:flutter/material.dart';

class InsightsInfoCard extends StatelessWidget {
  final String videoName;
  final String productionLine;
  final String dateTime;

  const InsightsInfoCard({
    super.key,
    required this.videoName,
    required this.productionLine,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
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
                  AppImages.report,
                  height: 20,
                  width: 20,
                  color: AppColors.black,
                ),
                const SizedBox(width: 8),
                Text(
                  "Based on \"$videoName\"",
                  style: AppTextStyles.urbanist16Regular(
                    color: AppColors.black600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Column(
              children: [
                InfoField(
                  text: productionLine,
                  image: AppImages.company,
                  imageColor: AppColors.black600,
                ),
                InfoField(
                  text: dateTime,
                  image: AppImages.date,
                  imageColor: AppColors.black600,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
