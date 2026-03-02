import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';

class EnhancedInsightCard extends StatefulWidget {
  final Report report;
  const EnhancedInsightCard({super.key, required this.report});

  @override
  State<EnhancedInsightCard> createState() => _EnhancedInsightCardState();
}

class _EnhancedInsightCardState extends State<EnhancedInsightCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black100),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            leading: Image.asset(
              AppImages.report,
              width: 20,
              height: 20,
              color: AppColors.black600,
            ),
            title: Text(
              'Based on "${widget.report.videoName}"',
              style: AppTextStyles.urbanist14Medium(color: AppColors.black600),
            ),
            trailing: Icon(
              _isExpanded ? Icons.expand_less : Icons.expand_more,
              color: AppColors.black600,
            ),
          ),
          if (_isExpanded)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _InfoChip(
                        icon: AppImages.company,
                        label: widget.report.productionLine.lineName,
                      ),
                      horizontalSpace(8),
                      _InfoChip(
                        icon: AppImages.date,
                        label: _formatDisplayDate(widget.report.reportDate),
                      ),
                    ],
                  ),
                  verticalSpace(12),
                  Row(
                    children: [
                      _StatusChip(
                        icon: AppImages.defected,
                        label: '${widget.report.defectiveCount} Defected',
                        color: AppColors.insightRed,
                        backgroundColor: AppColors.redBackground,
                      ),
                      horizontalSpace(8),
                      _StatusChip(
                        icon: AppImages.flawless,
                        label: '${widget.report.nonDefectiveCount} Flawless',
                        color: AppColors.turquoise500,
                        backgroundColor: AppColors.turquoise100,
                      ),
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  String _formatDisplayDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return "${date.hour}:${date.minute.toString().padLeft(2, '0')}, ${date.day} ${months[date.month - 1]}";
    } catch (e) {
      return dateString;
    }
  }
}

class _InfoChip extends StatelessWidget {
  final String icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 14, height: 14, color: AppColors.black600),
            horizontalSpace(6),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.urbanist12Regular(
                  color: AppColors.black600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String icon;
  final String label;
  final Color color;
  final Color backgroundColor;

  const _StatusChip({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Image.asset(icon, width: 14, height: 14, color: color),
            horizontalSpace(6),
            Expanded(
              child: Text(
                label,
                style: AppTextStyles.urbanist12Medium(color: color),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
