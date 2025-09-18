import 'package:chainly/feature/suppliers/presentation/screens/SupplierInfo.dart';
import 'package:flutter/material.dart';

class SupplierItem extends StatelessWidget {
  final String name;
  final String distance;

  const SupplierItem({super.key, required this.name, required this.distance});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SupplierInfoScreen()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(fontSize: 15)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.teal),
                  const SizedBox(width: 5),
                  Text(
                    distance,
                    style: const TextStyle(color: Colors.teal, fontSize: 14),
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
