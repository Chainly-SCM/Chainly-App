import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import '../widgets/supply_info_header.dart';
import '../widgets/suppliers_card.dart';

class SupplyInfoScreen extends StatefulWidget {
  final String name;
  final String carbon;

  const SupplyInfoScreen({super.key, required this.name, required this.carbon});

  @override
  State<SupplyInfoScreen> createState() => _SupplyInfoScreenState();
}

class _SupplyInfoScreenState extends State<SupplyInfoScreen> {
  int currentPage = 1;

  final List<Map<String, String>> suppliers = [
    {"name": "MaterialX", "carbon": "1.2 CO₂e"},
    {"name": "EcoLogistics", "carbon": "2.1 CO₂e"},
    {"name": "MaterialX", "carbon": "2.0 CO₂e"},
    {"name": "GreenTech", "carbon": "3.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.5 CO₂e"},
    {"name": "MaterialX", "carbon": "1.2 CO₂e"},
    {"name": "EcoLogistics", "carbon": "2.1 CO₂e"},
    {"name": "MaterialX", "carbon": "2.0 CO₂e"},
    {"name": "GreenTech", "carbon": "3.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.5 CO₂e"},
  ];

  @override
  Widget build(BuildContext context) {
    int itemsPerPage = 6;
    int totalPages = (suppliers.length / itemsPerPage).ceil();

    int startIndex = (currentPage - 1) * itemsPerPage;
    int endIndex = (startIndex + itemsPerPage > suppliers.length)
        ? suppliers.length
        : startIndex + itemsPerPage;

    List<Map<String, String>> currentItems = suppliers.sublist(
      startIndex,
      endIndex,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SupplyInfoHeader(title: widget.name),
              const SizedBox(height: 20),
              SuppliersCard(
                currentItems: currentItems,
                startIndex: startIndex,
                currentPage: currentPage,
                totalPages: totalPages,
                onPageChanged: (page) {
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
