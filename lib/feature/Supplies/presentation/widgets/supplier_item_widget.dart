import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';

class SupplierItemWidget extends StatelessWidget {
  final int index;
  final String name;
  final String carbon;

  const SupplierItemWidget({
    super.key,
    required this.index,
    required this.name,
    required this.carbon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Text("$index. "),
          Text(
            (name ?? 'Unknown').length > 20
                ? '${(name ?? 'Unknown').substring(0, 20)}...'
                : (name ?? 'Unknown'),
            style: const TextStyle(fontSize: 14),
            overflow: TextOverflow.ellipsis,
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
                  width: 20,
                  height: 20,
                  fit: BoxFit.contain,
                ),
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
    );
  }
}
