import 'package:chainly/Core/Theme/app_images.dart';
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xffEAEAEA)),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 6,
                child: InsightCard(
                  color: Colors.blue.shade100,
                  imagePath: AppImages.done,
                  value: insights?.deliveredOrders.toString() ?? "0",
                  label: "Delivered Orders",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: InsightCard(
                  color: Colors.purple.shade100,
                  imagePath: AppImages.cancelled,
                  value: insights?.cancelledOrders.toString() ?? "0",
                  label: "Cancelled",
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: InsightCard(
                  color: Colors.orange.shade100,
                  imagePath: AppImages.pending,
                  value: insights?.pendingOrders.toString() ?? "0",
                  label: "Pending orders",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: InsightCard(
                  color: Colors.pink.shade100,
                  imagePath: AppImages.order,
                  value: insights?.totalPlacedOrders.toString() ?? "0",
                  label: "Total placed orders",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
