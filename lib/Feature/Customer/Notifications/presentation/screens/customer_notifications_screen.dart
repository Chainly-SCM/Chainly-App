import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/Theme/app_images.dart';

class CustomerNotificationsScreen extends StatelessWidget {
  const CustomerNotificationsScreen({super.key});

  Widget _notificationTile({
    required BuildContext context,
    required String text,
    required bool highlighted,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: highlighted ? Colors.white : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: highlighted ? const Color(0xFF3EA397) : Colors.grey.shade300,
          width: highlighted ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              // color: highlighted ? const Color(0xFFDFF7F6) : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: highlighted
                    ? const Color(0xFF3EA397)
                    : Colors.grey.shade300,
                width: highlighted ? 1.2 : 1,
              ),
            ),
            child: Image.asset(
              AppImages.order,
              width: 20,
              height: 20,
              color: highlighted ? const Color(0xFF3EA397) : Colors.black54,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.urbanist14Regular().copyWith(
                color: highlighted ? const Color(0xFF3EA397) : Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // sample notifications (replace with your real data)
    final today = [
      'Your order #1289 placed and ready for processing.',
      'Your order #1289 placed and ready for processing.',
    ];
    final yesterday = ['Your order #1289 has been delivered.'];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notifications', style: AppTextStyles.urbanist23Regular()),
              const SizedBox(height: 18),
              Text(
                'Today, 04 Sep.',
                style: AppTextStyles.urbanist16SemiBold().copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 12),
              // today highlighted items
              ...today
                  .map(
                    (t) => _notificationTile(
                      context: context,
                      text: t,
                      highlighted: true,
                    ),
                  )
                  .toList(),
              const SizedBox(height: 12),
              Text(
                'Yesterday, 03 Sep.',
                style: AppTextStyles.urbanist16SemiBold().copyWith(
                  color: Colors.grey.shade700,
                ),
              ),
              const SizedBox(height: 12),
              ...yesterday
                  .map(
                    (t) => _notificationTile(
                      context: context,
                      text: t,
                      highlighted: false,
                    ),
                  )
                  .toList(),
              const SizedBox(height: 16),
              // filler to push content above bottom nav
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
