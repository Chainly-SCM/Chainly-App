import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/format_date.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';

class ReportItem extends StatelessWidget {
  final Report report;

  const ReportItem({super.key, required this.report});

  @override
  Widget build(BuildContext context) {
    final defectiveCount = report.defectiveCount;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: ListTile(
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: defectiveCount > 0
                ? Colors.red.withOpacity(0.2)
                : Colors.teal.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Image.asset(
              AppImages.insights,
              fit: BoxFit.cover,
              width: 10,
              height: 10,
            ),
          ),
        ),
        title: Text(
          'Based on "${report.videoName}"',
          style: AppTextStyles.urbanist18Medium(fontSize: 14),
        ),
        subtitle: Text('${formatDateForDisplay(report.reportDate)} · \n'),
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
