import '../../../../core/helpers/exports.dart';
import '../widgets/custom_buttons.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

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
                children: const [
                  StatusChip(
                    text: "Delivered",
                    selected: false,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 10),
                  StatusChip(
                    text: "Cancelled",
                    selected: false,
                    color: Colors.red,
                  ),
                  SizedBox(width: 10),
                  StatusChip(
                    text: "Pending",
                    selected: false,
                    color: Colors.purple,
                  ),
                  SizedBox(width: 10),
                  StatusChip(
                    text: "InTransit",
                    selected: false,
                    color: Colors.blue,
                  ),
                  SizedBox(width: 10),
                  StatusChip(
                    text: "Shipped",
                    selected: false,
                    color: Colors.orange,
                  ),
                ],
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
                  child: CustomButton(text: "Apply Filter", onPressed: () {}),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
