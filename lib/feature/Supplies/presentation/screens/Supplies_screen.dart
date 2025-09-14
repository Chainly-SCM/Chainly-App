import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:flutter/material.dart';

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
    {"name": "Transitional Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Organic Cotton", "carbon": "2.5 CO₂e"},
    {"name": "Egyptian Cotton", "carbon": "4.5 CO₂e"},
    {"name": "Pima Cotton", "carbon": "4 CO₂e"},
    {"name": "Transitional Cotton", "carbon": "2.5 CO₂e"},
  ];

  @override
  Widget build(BuildContext context) {
    final totalPages = (supplies.length / itemsPerPage).ceil();
    final startIndex = (currentPage - 1) * itemsPerPage;
    final endIndex =
        (startIndex + itemsPerPage <= supplies.length)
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
              Container(
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey, size: 20),
                    const SizedBox(width: 6),
                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Cotton",
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Supplies",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 30),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Supply",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black38,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        "Carbon Footprint",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          color: Colors.black38,
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.swap_vert, size: 16, color: Colors.black38),
                    ],
                  ),
                ],
              ),
              const Divider(thickness: 1, height: 20),

              Expanded(
                child: ListView.separated(
                  itemCount: paginated.length,
                  separatorBuilder:
                      (_, __) => const Divider(
                        thickness: 0.8,
                        height: 20,
                        color: Colors.grey,
                      ),
                  itemBuilder: (context, index) {
                    final item = paginated[index];
                    return InkWell(
                      onTap:
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => SupplyInfoScreen(
                                    name: item["name"],
                                    carbon: item["carbon"],
                                  ),
                            ),
                          ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              item["name"],
                              style: const TextStyle(fontSize: 14),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.teal.shade50,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    AppImages.eco,
                                    height: 14,
                                    width: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    item["carbon"],
                                    style: const TextStyle(
                                      color: Colors.teal,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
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
