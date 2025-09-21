import 'package:chainly/feature/Auth/auth_imports.dart';

import '../../../../core/helpers/exports.dart';

class FilterDataction extends StatelessWidget {
  final bool showAmountAndStatus; 
  const FilterDataction({
    super.key,
    this.showAmountAndStatus = true,   });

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
