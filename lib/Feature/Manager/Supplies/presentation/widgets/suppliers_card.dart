import 'package:chainly/core/helpers/exports.dart' hide SupplierItem;
import 'package:chainly/Feature/Manager/Supplies/data/models/suppliers/supplier_item.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'supplier_item_widget.dart';

class SuppliersCard extends StatelessWidget {
  final List<SupplierItem> suppliers;
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;
  final VoidCallback onSortToggle;
  final String sortOrder;

  const SuppliersCard({
    super.key,
    required this.suppliers,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    required this.onSortToggle,
    required this.sortOrder,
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
            // ---- Header with Sort ----
            Row(
              children: [
                Image.asset(AppImages.suppliers, width: 24, height: 24),
                const SizedBox(width: 8),
                const Text(
                  "Suppliers & Carbon Footprint",
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onSortToggle,
                  icon: Icon(
                    sortOrder == 'asc'
                        ? Icons.arrow_upward
                        : Icons.arrow_downward,
                    color: Colors.grey,
                  ),
                  tooltip: 'Sort',
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ---- Suppliers list ----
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
            // ---- Pagination ----
            AppPagination(
              currentPage: currentPage,
              totalPages: totalPages,
              onPageChanged: onPageChanged,
              totalCount: 10,
              pageSize: 10,
            ),
          ],
        ),
      ),
    );
  }
}
