// widgets/defected_products_card.dart
import 'package:chainly/feature/Insights/data/models/report_summary_model.dart';
import 'package:flutter/material.dart';

class DefectedProductsCard extends StatelessWidget {
  final ReportSummaryModel summary;

  const DefectedProductsCard({super.key, required this.summary});

  /// Helper method to safely get substring without range errors
  String _getSafeSubstring(String text, int maxLength) {
    if (text.isEmpty) return 'N/A';
    return text.length <= maxLength ? text : text.substring(0, maxLength);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildDefectedProductsList(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Icon(Icons.warning_amber, color: Color(0xFFE57373)),
        const SizedBox(width: 8),
        const Text(
          "Defected Products",
          style: TextStyle(fontWeight: FontWeight.w500),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: const Color(0xFFE57373).withOpacity(0.2),
          ),
          child: Text(
            "${summary.defectiveProductsCount} of ${summary.totalProducts} defected",
            style: const TextStyle(
              color: Color(0xFFE57373),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDefectedProductsList() {
    return Column(
      children: summary.defectiveProducts
          .map(
            (product) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.teal.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.inventory_2,
                      color: Colors.teal,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#${_getSafeSubstring(product.id, 8)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product.detectedAt,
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
          )
          .toList(),
    );
  }
}
