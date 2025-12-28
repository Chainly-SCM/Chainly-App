import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:flutter_svg/svg.dart';

class CustomerNotificationsScreen extends StatelessWidget {
  const CustomerNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              Text('Notifications', style: AppTextStyles.fontH2()),
              verticalSpace(16),
              Text(
                'Today, 04 Sep.',
                style: AppTextStyles.body1(color: AppColors.black500),
              ),
              verticalSpace(12),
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
              verticalSpace(12),
              Text(
                'Yesterday, 03 Sep.',
                style: AppTextStyles.body1(color: AppColors.black500),
              ),
              verticalSpace(12),
              ...yesterday
                  .map(
                    (t) => _notificationTile(
                      context: context,
                      text: t,
                      highlighted: false,
                    ),
                  )
                  .toList(),
              verticalSpace(16),
              // filler to push content above bottom nav
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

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
        borderRadius: BorderRadius.circular(20),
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
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: highlighted
                    ? AppColors.turquoise500
                    : Colors.grey.shade300,
                width: highlighted ? 1.2 : 1,
              ),
            ),
            child: SvgPicture.asset(
              AppImages.productSVG,
              width: 20,
              height: 20,
              color: highlighted ? AppColors.turquoise500 : Colors.black54,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.body3(
                color: highlighted ? AppColors.turquoise500 : Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
