import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/feature/home/presentation/widgets/insight_card.dart';

class InsightsSection extends StatelessWidget {
  const InsightsSection({super.key});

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
                  value: "120",
                  label: "Delivered Orders",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: InsightCard(
                  color: Colors.purple.shade100,
                  imagePath: AppImages.cancelled,
                  value: "100",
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
                  value: "20",
                  label: "Pending orders",
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: InsightCard(
                  color: Colors.pink.shade100,
                  imagePath: AppImages.order,
                  value: "120",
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
