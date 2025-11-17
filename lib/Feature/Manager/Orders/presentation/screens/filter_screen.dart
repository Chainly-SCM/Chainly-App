import 'package:chainly/Core/helpers/exports.dart';
import '../widgets/custom_buttons.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedStatus;

  final List<Map<String, dynamic>> statuses = [
    {'text': 'Delivered', 'color': AppColors.primary},
    {'text': 'Cancelled', 'color': Colors.red},
    {'text': 'Pending', 'color': Colors.purple},
    {'text': 'InTransit', 'color': Colors.blue},
    {'text': 'Shipped', 'color': Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: const BoxDecoration(
              color: AppColors.lightGrey,
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        title: const Text(
          "Filter By",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle("Status"),
            const SizedBox(height: 10),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: statuses.map((s) {
                  final text = s['text'] as String;
                  final color = s['color'] as Color;
                  final isSelected = selectedStatus == text;
                  return Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: GestureDetector(
                      onTap: () => setState(
                        () => selectedStatus = isSelected ? null : text,
                      ),
                      child: StatusChip(
                        text: text,
                        selected: isSelected,
                        color: color,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 40),

            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: CustomButton(
                    text: "Cancel",
                    onPressed: () => Navigator.pop(context),
                    isOutlined: true,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: CustomButton(
                    text: "Apply Filter",
                    onPressed: () => Navigator.pop(context, selectedStatus),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
