import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/config/routes/routes.dart';

class RecentInsightsHeader extends StatelessWidget {
  const RecentInsightsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Last Generated Insights",
          style: AppTextStyles.body1Medium(color: AppColors.black500),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, Routes.allInsights);
          },
          child: Text(
            "See All",
            style: AppTextStyles.body3Medium(color: AppColors.black700),
          ),
        ),
      ],
    );
  }
}
