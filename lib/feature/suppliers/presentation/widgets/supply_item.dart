import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';

class SupplyItem extends StatelessWidget {
  final String name;
  final String carbon;

  const SupplyItem({super.key, required this.name, required this.carbon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(fontSize: 14)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Image.asset(AppImages.eco, height: 14, width: 14),
                  const SizedBox(width: 4),
                  Text(
                    carbon,
                    style: const TextStyle(color: Colors.teal, fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
