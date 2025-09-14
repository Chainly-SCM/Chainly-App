import '../../../../core/helpers/exports.dart';
import '../widgets/custom_buttons.dart';

class FilterScreen extends StatelessWidget {
  final bool showAmountAndStatus; // 👈 باراميتر يتحكم في العرض

  const FilterScreen({
    super.key,
    this.showAmountAndStatus = true, // 👈 الافتراضي يعرضهم
  });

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

            /// 👇 هيظهر فقط لو showAmountAndStatus = true
            if (showAmountAndStatus) ...[
              const SectionTitle("Amount Range"),
              const SizedBox(height: 10),
              Row(
                children: const [
                  Expanded(child: InputBox(label: "Min")),
                  SizedBox(width: 12),
                  Text(":", style: TextStyle(fontSize: 18)),
                  SizedBox(width: 12),
                  Expanded(child: InputBox(label: "Max")),
                ],
              ),
              const SizedBox(height: 24),

              const SectionTitle("Status"),
              const SizedBox(height: 10),
              Row(
                children: const [
                  StatusChip(
                    text: "Delivered",
                    selected: true,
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
                    text: "Processing",
                    selected: false,
                    color: Colors.purple,
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],

            /// جزء التاريخ مش بيتأثر
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SectionTitle("Date"),
                SizedBox(height: 10),
                DateField(label: "Start Date:"),
                SizedBox(height: 14),
                DateField(label: "End Date:"),
              ],
            ),
            const SizedBox(height: 50),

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
