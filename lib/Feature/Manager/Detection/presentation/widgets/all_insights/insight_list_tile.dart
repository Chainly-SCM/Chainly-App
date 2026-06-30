import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_model.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:chainly/core/helpers/format_date.dart';
import 'package:flutter/material.dart';

class InsightListTile extends StatelessWidget {
  final Report report;

  const InsightListTile({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black100),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.turquoise100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Image.asset(AppImages.insights),
          ),
        ),
        title: Text(
          'Based on "${report.videoName}"',
          style: AppTextStyles.urbanist14Medium(),
        ),
        subtitle: Text(formatDateForDisplay(report.startedAt)),
        onTap: () {
          Navigator.pushNamed(
            context,
            Routes.oneInsightDetails,
            arguments: report.reportId,
          );
        },
      ),
    );
  }
}
