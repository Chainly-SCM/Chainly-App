import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import '../../data/models/order_model.dart';
import '../widgets/info_field.dart';
import '../widgets/expandable_location.dart';

class OrderDetailsScreen extends StatelessWidget {
  final OrderModel order;
  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: const BoxDecoration(
              color: AppColors.lightGrey,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        title: const Text(
          "Order Details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Container(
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
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  InfoField(text: order.id),
                  const InfoField(text: '#publiccode'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Tracking',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ExpandableLocation(
              title: "Company's Location",
              status: "Pending",
              fields: const [
                InfoField(text: '02.09.2025', image: AppImages.date),
                InfoField(text: 'Adham Sherif', image: AppImages.face),
                InfoField(text: 'Notes', image: AppImages.notes),
              ],
            ),
            ExpandableLocation(
              title: "Montazah Heights, Alex",
              status: "InTransit",
              fields: const [
                InfoField(text: '02.09.2025', image: AppImages.date),
                InfoField(text: 'Adham Sherif', image: AppImages.face),
                InfoField(text: 'Notes', image: AppImages.notes),
              ],
            ),
            ExpandableLocation(
              title: "El-Qamar Shores, Red Sea",
              status: "InTransit",
              fields: const [
                InfoField(text: '02.09.2025', image: AppImages.date),
                InfoField(text: 'Adham Sherif', image: AppImages.face),
                InfoField(text: 'Notes', image: AppImages.notes),
              ],
            ),
            ExpandableLocation(
              title: "User's Location",
              status: "Delivered",
              fields: const [
                InfoField(text: '02.09.2025', image: AppImages.date),
                InfoField(text: 'Adham Sherif', image: AppImages.face),
                InfoField(text: 'Notes', image: AppImages.notes),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
