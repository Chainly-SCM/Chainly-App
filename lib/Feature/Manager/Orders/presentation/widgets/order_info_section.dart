import 'package:chainly/Feature/Shared/utils/info_field.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';

class OrderInfoSection extends StatelessWidget {
  final String orderId;
  final String publicCode;

  const OrderInfoSection({
    super.key,
    required this.orderId,
    required this.publicCode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                AppImages.order,
                width: 24,
                height: 24,
                color: Colors.black54,
              ),
              const SizedBox(width: 8),
              const Text(
                'Order Information',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
              ),
            ],
          ),
          const SizedBox(height: 12),
          InfoField(text: orderId),
          const SizedBox(height: 12),
          InfoField(text: publicCode.isNotEmpty ? publicCode : 'N/A'),
        ],
      ),
    );
  }
}
