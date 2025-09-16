import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Supplies/presentation/screens/SupplyInfoScreen.dart';

class SupplyItemWidget extends StatelessWidget {
  final Map<String, dynamic> item;
  const SupplyItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SupplyInfoScreen(
            name: item["name"],
            carbon: item["carbon"],
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              item["name"],
              style: const TextStyle(fontSize: 14),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Image.asset(
                    AppImages.eco,
                    height: 14,
                    width: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    item["carbon"],
                    style: const TextStyle(
                      color: Colors.teal,
                      fontSize: 13,
                    ),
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
