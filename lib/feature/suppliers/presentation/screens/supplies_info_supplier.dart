import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/supplies_header.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/supply_item.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/utils/pagination_widget.dart';

class SuppliesInfo extends StatelessWidget {
  const SuppliesInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final supplies = [
      {'name': 'Organic Cotton', 'carbon': '1.2 CO₂e'},
      {'name': 'Recycled Polyester', 'carbon': '2.1 CO₂e'},
      {'name': 'Canva Rolls', 'carbon': '2.3 CO₂e'},
      {'name': 'Bamboo Fiber', 'carbon': '3.1 CO₂e'},
      {'name': 'Hemp Textile', 'carbon': '1.9 CO₂e'},
      {'name': 'Linen Sheets', 'carbon': '2.5 CO₂e'},
    ];
    return Scaffold(
      body: Column(
        children: [
          AppHeader(
            title: 'Supplies',
            actions: const [
              Padding(
                padding: EdgeInsets.only(right: 12),
                child: Icon(Icons.search, color: Colors.black),
              ),
            ],
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xffF6F6F6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SuppliesHeader(),
                    const SizedBox(height: 16),
                    Expanded(
                      child: PaginatedListView<Map<String, String>>(
                        items: supplies,
                        itemsPerPage: 3,
                        itemBuilder: (context, item) => SupplyItem(
                          name: item['name']!,
                          carbon: item['carbon']!,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
