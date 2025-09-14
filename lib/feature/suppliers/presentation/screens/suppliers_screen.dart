import 'package:chainly/feature/suppliers/presentation/screens/SupplierInfo.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/add_button.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:flutter/material.dart';

class SuppliersScreen extends StatelessWidget {
  SuppliersScreen({super.key});

  final List<Map<String, dynamic>> suppliers = List.generate(
    25,
    (i) => {"name": "Supplier ${i + 1}", "distance": 5 + i * 2},
  );

  String formatDistance(dynamic distance) => "$distance km";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 90),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SearchBarWidget(),
              const SizedBox(height: 36),
              const TitleWidget(),
              const SizedBox(height: 26),
              const HeaderRow(),
              const Divider(thickness: 1, height: 24),

              Expanded(
                child: PaginatedListView<Map<String, dynamic>>(
                  items: suppliers,
                  itemsPerPage: 5,
                  itemBuilder: (context, item) {
                    return SupplierItem(
                      name: item['name'],
                      distance: formatDistance(item['distance']),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: const AddSupplierButton(),
    );
  }
}

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: "Search suppliers...",
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Suppliers",
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade800,
      ),
    );
  }
}

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supplier",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Colors.black38,
          ),
        ),
        Row(
          children: [
            Text(
              "Distance",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: Colors.black38,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.swap_vert, size: 18, color: Colors.black38),
          ],
        ),
      ],
    );
  }
}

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
      separatorBuilder:
          (_, __) =>
              const Divider(thickness: 0.8, height: 28, color: Colors.grey),
      itemBuilder: (context, index) {
        final item = suppliers[index];
        return SupplierItem(
          name: item['name'],
          distance: formatDistance(item['distance']),
        );
      },
    );
  }
}

/// 🧱 عنصر المورد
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
