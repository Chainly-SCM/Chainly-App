import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';

class ImportingSheetScreen extends StatelessWidget {
  final String title;
  final String buttonText;
  final VoidCallback onPressed;

  const ImportingSheetScreen({
    super.key,
    required this.title,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 20),
          AppHeader(title: title),
          const SizedBox(height: 24),

          _buildCustomTile(
            title: "General Instructions",
            children: const [
              Text("The file must be an Excel file (xlsx/xls)."),
              SizedBox(height: 8),
              Text(
                "The file must contain 3 sheets in this exact order (order is required, but sheet names are not):",
              ),
              SizedBox(height: 8),
              Text("Sheet 1 ➜ Suppliers"),
              Text("Sheet 2 ➜ Materials"),
              Text("Sheet 3 ➜ SupplierMaterials"),
            ],
          ),
          const SizedBox(height: 12),
          _buildCustomTile(
            title: "Supplier sheet instructions",
            children: const [
              Text("Required columns:"),
              Text("SupplierId"),
              Text("Name"),
              Text("LocationLongitude"),
              Text("LocationLatitude"),
              Text("Sector"),
              Text("FacilityType"),
              Text("ProductType"),
            ],
          ),
          const SizedBox(height: 12),
          _buildCustomTile(
            title: "Materials sheet instructions",
            children: const [
              Text("Required columns:"),
              Text("MaterialId"),
              Text("Name"),
              Text("Unit"),
              Text("EmissionValue"),
            ],
          ),
          const SizedBox(height: 12),
          _buildCustomTile(
            title: "Supplier/Material sheet instructions",
            children: const [
              Text("Defines the relationship between suppliers and materials."),
              Text("Required columns:"),
              Text("SupplierId"),
              Text("MaterialId"),
            ],
          ),
          const SizedBox(height: 24),

          // زرار ديناميكي
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              minimumSize: const Size(double.infinity, 58),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: onPressed,
            label: Text(
              buttonText,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildCustomTile({
    required String title,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          collapsedIconColor: Colors.black,
          iconColor: Colors.black,
          title: Row(
            children: [
              Image.asset(
                AppImages.sheet,
                height: 20,
                width: 20,
                color: AppColors.darkGrey,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: AppColors.darkGrey,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          children: [
            Container(
              width: double.infinity,
              margin: const EdgeInsets.all(12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: children,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
