import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:flutter/material.dart';
import '../widgets/supplies_header_widget.dart';
import '../widgets/supplies_table_header_widget.dart';
import '../widgets/supply_item_widget.dart';

class SuppliesScreen extends StatefulWidget {
  const SuppliesScreen({super.key});

  @override
  State<SuppliesScreen> createState() => _SuppliesScreenState();
}

class _SuppliesScreenState extends State<SuppliesScreen> {
  int currentPage = 1;
  final int itemsPerPage = 4;

  final List<Map<String, dynamic>> supplies = [
    {"name": "Organic Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Egyptian Cotton", "carbon": "4.5 CO₂e"},
    {"name": "Pima Cotton", "carbon": "4 CO₂e"},
    {"name": "Transitional Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Organic Cotton", "carbon": "2.5 CO₂e"},
    {"name": "N Cotton", "carbon": "4.5 CO₂e"},
    {"name": "Pima Cotton", "carbon": "4 CO₂e"},
    {"name": "Transitional Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Organic Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Egyptian Cotton", "carbon": "4.5 CO₂e"},
    {"name": "Pima Cotton", "carbon": "4 CO₂e"},
    {"name": "Transitional Cotton", "carbon": "2.5 CO₂e"},
    {"name": "N Cotton", "carbon": "4.5 CO₂e"},
    {"name": "Pima Cotton", "carbon": "4 CO₂e"},
  ];

  @override
  Widget build(BuildContext context) {
    final totalPages = (supplies.length / itemsPerPage).ceil();
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex = (startIndex + itemsPerPage <= supplies.length)
        ? startIndex + itemsPerPage
        : supplies.length;

    final paginated = supplies.sublist(startIndex, endIndex);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SearchBarWidget(),
              const SizedBox(height: 20),
              const SuppliesHeaderWidget(),
              const SizedBox(height: 30),
              const SuppliesTableHeaderWidget(),
              const Divider(thickness: 1, height: 20),

              Expanded(
                child: ListView.separated(
                  itemCount: paginated.length,
                  separatorBuilder: (_, __) => const Divider(
                    thickness: 0.8,
                    height: 20,
                    color: Colors.grey,
                  ),
                  itemBuilder: (context, index) {
                    final item = paginated[index];
                    return SupplyItemWidget(item: item);
                  },
                ),
              ),
              const SizedBox(height: 10),

              PaginationWidget(
                totalPages: totalPages,
                currentPage: currentPage,
                onPageChange: (page) {
                  setState(() => currentPage = page);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
