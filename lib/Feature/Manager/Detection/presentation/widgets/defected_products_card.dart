import 'package:flutter/material.dart';
import 'package:chainly/Core/Theme/app_images.dart';

class DefectedProductsCard extends StatelessWidget {
  final int defectedProducts;
  final int totalProducts;
  final String productionLine;
  final bool isDefected;
  final List<Map<String, String>> items;

  const DefectedProductsCard({
    super.key,
    required this.defectedProducts,
    required this.totalProducts,
    required this.productionLine,
    required this.isDefected,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 12, 10, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppImages.defected, width: 24, height: 24),
                const SizedBox(width: 8),
                const Text(
                  "Defected Products",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color(0xFFE57373).withOpacity(0.2),
                  ),
                  child: Text(
                    "$defectedProducts of $totalProducts defected",
                    style: const TextStyle(
                      color: Color(0xFFE57373),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Image.asset(AppImages.factory, width: 24, height: 24),
                  const SizedBox(width: 8),
                  Text(
                    productionLine,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...items.map(
              (item) => Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Icon(
                      isDefected ? Icons.warning : Icons.check_circle,
                      color: isDefected ? Colors.red : Colors.teal,
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["id"]!,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          item["date"]!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
