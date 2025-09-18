import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import '../widgets/custom_tile.dart';
import '../widgets/import_button.dart';
import '../widgets/app_header.dart';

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
          AppHeader(title: "Importing Sheet"),
          const SizedBox(height: 24),

          const CustomTile(
            title: "General Instructions",
            children: [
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
          const CustomTile(
            title: "Supplier sheet instructions",
            children: [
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
          const CustomTile(
            title: "Materials sheet instructions",
            children: [
              Text("Required columns:"),
              Text("MaterialId"),
              Text("Name"),
              Text("Unit"),
              Text("EmissionValue"),
            ],
          ),
          const SizedBox(height: 12),
          const CustomTile(
            title: "Supplier/Material sheet instructions",
            children: [
              Text("Defines the relationship between suppliers and materials."),
              Text("Required columns:"),
              Text("SupplierId"),
              Text("MaterialId"),
            ],
          ),
          const SizedBox(height: 24),

          ImportButton(buttonText: buttonText, onPressed: onPressed),
        ],
      ),
    );
  }
}
