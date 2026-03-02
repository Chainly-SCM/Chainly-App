import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import '../widgets/custom_buttons.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  String? selectedStatus;

  final List<String> statuses = [
    'Delivered',
    'Cancelled',
    'Shipped',
    'Pending',
    'InTransit',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(30),
            Padding(
              padding: const EdgeInsets.only(right: 30),
              child: BackScreenHeader(context, text: 'Filter By'),
            ),
            verticalSpace(16),
            Text("Status", style: AppTextStyles.body1()),
            verticalSpace(10),
            Wrap(
              spacing: 8,
              runSpacing: 12,
              children: statuses.map((status) {
                final isSelected = selectedStatus == status;
                return GestureDetector(
                  onTap: () => setState(
                    () => selectedStatus = isSelected ? null : status,
                  ),
                  child: buildStatusBadge(
                    status,
                    fontSize: 15,
                    isActive: isSelected,
                  ),
                );
              }).toList(),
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
