import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/enhanced_insight_card.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'package:flutter/material.dart';

class ReportsListCard extends StatelessWidget {
  final List<Report> reports;
  final int currentPage;
  final int totalPages;
  final int totalCount;
  final Function(int) onPageChanged;

  const ReportsListCard({
    super.key,
    required this.reports,
    required this.currentPage,
    required this.totalPages,
    required this.totalCount,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  AppImages.insights,
                  color: AppColors.black600,
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 8),
                Text(
                  "Reports",
                  style: AppTextStyles.fontTaglineMedium(
                    color: AppColors.black600,
                  ),
                ),
              ],
            ),
            verticalSpace(16),
            ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: reports.length,
              itemBuilder: (context, index) {
                return EnhancedInsightCard(report: reports[index]);
              },
            ),

            verticalSpace(20),
            // Dummy Pagination
            AppPagination(
              currentPage: currentPage,
              totalPages: totalPages,
              onPageChanged: onPageChanged,
              totalCount: totalCount,
              pageSize: 10,
            ),
            verticalSpace(10),
          ],
        ),
      ),
    );
  }
}
