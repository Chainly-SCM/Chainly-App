import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/import_suppliers_uploader.dart';
import 'package:chainly/Feature/Shared/utils/custom_tile.dart';

class ImportingSupplierSheetScreen extends StatelessWidget {
  const ImportingSupplierSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          verticalSpace(25),
          BackScreenHeader(context, text: "Import Supplier Sheet"),
          verticalSpace(10),
          CustomTile(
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
          CustomTile(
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
          CustomTile(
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
          CustomTile(
            title: "Supplier/Material sheet instructions",
            children: const [
              Text("Defines the relationship between suppliers and materials."),
              Text("Required columns:"),
              Text("SupplierId"),
              Text("MaterialId"),
            ],
          ),
          const SizedBox(height: 24),
          CustomButton(
            text: "Import Sheet",
            onPressed: () {
              pickAndUploadSuppliers(context);
            },
          ),
        ],
      ),
    );
  }
}
