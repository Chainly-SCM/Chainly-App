import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supplier_item.dart';

class SupplierList extends StatelessWidget {
  final List<Map<String, dynamic>> suppliers;
  final String Function(dynamic) formatDistance;

  const SupplierList({
    super.key,
    required this.suppliers,
    required this.formatDistance,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: suppliers.length,
      separatorBuilder: (_, __) =>
          const Divider(thickness: 0.8, height: 28, color: Colors.grey),
      itemBuilder: (context, index) {
        final item = suppliers[index];
        return SupplierItem(
          id: item['id'] is int
              ? item['id'] as int
              : int.parse(item['id'].toString()),
          name: item['name'],
          distance: formatDistance(item['distance']),
        );
      },
    );
  }
}
