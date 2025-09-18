import 'package:chainly/core/utils/pagination_widget.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/add_button.dart';
import 'package:flutter/material.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/title_widget.dart';
import '../widgets/header_row.dart';
import '../widgets/supplier_item.dart';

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
