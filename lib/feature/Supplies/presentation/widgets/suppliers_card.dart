import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart' hide SupplierItem;
import 'supplier_item.dart';
import 'suppliers_pagination.dart';

class SuppliersCard extends StatelessWidget {
  final List<Map<String, String>> currentItems;
  final int startIndex;
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const SuppliersCard({
    super.key,
    required this.currentItems,
    required this.startIndex,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// العنوان
            Row(
              children: [
                Image.asset(
                  AppImages.suppliers,
                  width: 24,
                  height: 24,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 8),
                const Text(
                  "Suppliers & Carbon Footprint",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                const Icon(Icons.swap_vert, color: Colors.grey),
              ],
            ),

            const SizedBox(height: 16),

            /// اللستة
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: currentItems.length,
              itemBuilder: (context, index) {
                final item = currentItems[index];
                return SupplierItem(
                  index: index + 1 + startIndex,
                  name: item["name"]!,
                  carbon: item["carbon"]!,
                );
              },
            ),

            /// الباجينيشن
            SuppliersPagination(
              currentPage: currentPage,
              totalPages: totalPages,
              onPageChanged: onPageChanged,
            ),
          ],
        ),
      ),
    );
  }
}
