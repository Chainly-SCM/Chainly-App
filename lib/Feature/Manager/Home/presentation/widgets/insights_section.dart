import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Manager/Home/data/models/insights/insights_model.dart';
import 'package:chainly/Feature/Manager/Home/presentation/widgets/insight_card.dart';
import 'package:flutter/material.dart';

class InsightsSection extends StatelessWidget {
  final InsightsModel? insights;

  const InsightsSection({super.key, this.insights});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black50, width: 1.5),
      ),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 6,
                  child: InsightCard(
                    color: AppColors.insightBlue,
                    imagePath: AppImages.done,
                    value: insights?.deliveredOrders.toString() ?? "0",
                    label: "Delivered Orders",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 4,
                  child: InsightCard(
                    color: AppColors.insightPurple,
                    imagePath: AppImages.cancelled,
                    value: insights?.cancelledOrders.toString() ?? "0",
                    label: "Cancelled",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 1,
                  child: InsightCard(
                    color: AppColors.insightOrange,
                    imagePath: AppImages.pending,
                    value: insights?.pendingOrders.toString() ?? "0",
                    label: "Pending orders",
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: InsightCard(
                    color: AppColors.insightPink,
                    imagePath: AppImages.order,
                    value: insights?.totalPlacedOrders.toString() ?? "0",
                    label: "Total placed orders",
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
