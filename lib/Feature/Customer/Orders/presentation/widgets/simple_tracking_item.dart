import 'package:chainly/Core/helpers/exports.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/status_badge.dart';

class SimpleTrackingItem extends StatelessWidget {
  final String location;
  final String date;
  final String status;

  const SimpleTrackingItem({
    super.key,
    required this.location,
    required this.date,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      AppImages.location,
                      width: 20,
                      height: 20,
                      color: Colors.black54,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        location,
                        style: AppTextStyles.urbanist14Medium(),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 28),
                  child: Text(
                    date,
                    style: AppTextStyles.urbanist12Regular(
                      color: Colors.grey.shade600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StatusBadge(status: status),
        ],
      ),
    );
  }
}
