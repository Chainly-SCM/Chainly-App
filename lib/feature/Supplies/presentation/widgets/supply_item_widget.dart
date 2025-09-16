import 'package:chainly/feature/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Supplies/data/models/material_item.dart';

class SupplyItemWidget extends StatelessWidget {
  final MaterialItem item;

  const SupplyItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                SupplyInfoScreen(name: item.name, carbon: item.carbonFootprint),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Name
            Expanded(
              child: Text(
                item.name ?? 'Unknown',
                style: textTheme.bodyMedium?.copyWith(fontSize: 14),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),

            // Carbon badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AppImages.eco, height: 14, width: 14),
                  const SizedBox(width: 4),
                  Text(
                    item.carbonFootprint ?? '—',
                    style: textTheme.bodySmall?.copyWith(
                      color: Colors.teal,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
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
