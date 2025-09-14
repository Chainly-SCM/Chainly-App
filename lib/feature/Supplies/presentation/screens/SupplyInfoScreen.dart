import 'package:chainly/core/helpers/exports.dart';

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
    {"name": "MaterialX", "carbon": "4.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.5 CO₂e"},
    {"name": "MaterialX", "carbon": "1.2 CO₂e"},
    {"name": "EcoLogistics", "carbon": "2.1 CO₂e"},
    {"name": "MaterialX", "carbon": "2.0 CO₂e"},
    {"name": "GreenTech", "carbon": "3.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.0 CO₂e"},
    {"name": "MaterialX", "carbon": "4.5 CO₂e"},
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
    int endIndex =
        (startIndex + itemsPerPage > suppliers.length)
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
              /// 🔙 Back button + Title
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    widget.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              /// 🔹 الكارت
              Card(
                color: const Color(0xffF6F6F6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// العنوان
                      Row(
                        children: [
                          Image.asset(
                            AppImages.suppliers,
                            width: 24,
                            height: 24,
                            fit: BoxFit.contain,
                          ),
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

                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: currentItems.length,
                        itemBuilder: (context, index) {
                          final item = currentItems[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "${index + 1 + startIndex}. ${item["name"]}",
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
                                        width: 20,
                                        height: 20,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        item["carbon"]!,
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
                          );
                        },
                      ),

                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left, size: 20),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                onPressed:
                                    currentPage > 1
                                        ? () {
                                          setState(() {
                                            currentPage--;
                                          });
                                        }
                                        : null,
                              ),
                              ..._buildPageNumbers(totalPages),
                              IconButton(
                                icon: const Icon(Icons.chevron_right, size: 20),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                onPressed:
                                    currentPage < totalPages
                                        ? () {
                                          setState(() {
                                            currentPage++;
                                          });
                                        }
                                        : null,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPageNumbers(int totalPages) {
    List<Widget> pages = [];

    if (totalPages <= 4) {
      for (int i = 1; i <= totalPages; i++) {
        pages.add(_buildPageButton(i));
      }
    } else {
      for (int i = 1; i <= 3; i++) {
        pages.add(_buildPageButton(i));
      }

      if (currentPage > 3 && currentPage < totalPages - 2) {
        pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
        pages.add(_buildPageButton(currentPage));
      }

      pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
      pages.add(_buildPageButton(totalPages));
    }

    return pages;
  }

  Widget _buildPageButton(int page) {
    bool isSelected = currentPage == page;
    return InkWell(
      onTap: () {
        setState(() {
          currentPage = page;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          "$page",
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}
