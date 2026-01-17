import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/format_date.dart';
import 'package:flutter/material.dart';

class InsightListTile extends StatelessWidget {
  final Report report;

  const InsightListTile({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    // Handle cases where defect data might be missing
    final hasDefectData = report.totalProducts > 0;
    // Calculate defectRate just in case we want to display it, though it wasn't used in the original tile directly except for logic
    // final defectRate = hasDefectData
    //     ? _safeDefectRateText(
    //         report.defectiveCount,
    //         report.totalProducts,
    //       )
    //     : 'N/A';

    return Container(
      height: 80,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.teal.shade50),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: hasDefectData
                ? (report.defectiveCount > 0
                      ? Colors.red.withOpacity(0.2)
                      : AppColors.turquoise500)
                : AppColors.turquoise100,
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
        subtitle: Text(formatDateForDisplay(report.reportDate)),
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
