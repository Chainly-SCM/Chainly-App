import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart' hide SupplierItem;
import 'package:chainly/feature/Supplies/data/models/suppliers/supplier_item.dart';
import 'supplier_item_widget.dart';
import 'suppliers_pagination.dart';

class SuppliersCard extends StatelessWidget {
  final List<SupplierItem> suppliers;
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const SuppliersCard({
    super.key,
    required this.suppliers,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(AppImages.suppliers, width: 24, height: 24),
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

            Expanded(
              child: ListView.builder(
                itemCount: suppliers.length,
                itemBuilder: (context, index) {
                  final s = suppliers[index];
                  return SupplierItemWidget(
                    index: index + 1,
                    name: s.name,
                    carbon: s.carbonFootprint,
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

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
