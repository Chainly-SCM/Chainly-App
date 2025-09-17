import 'package:chainly/feature/suppliers/presentation/screens/ImportingSheet.dart';
import 'package:chainly/feature/suppliers/presentation/screens/add_manual_supplier.dart';
import 'package:flutter/material.dart';

class AddSupplierButton extends StatelessWidget {
  const AddSupplierButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, -100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      elevation: 6,
      onSelected: (value) {
        if (value == 'manual') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const NewSupplierScreen()),
          );
        } else if (value == 'import') {
          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (_) => ImportingSheetScreen(
      title: "Import Suppliers Sheet",
      buttonText: "Import Suppliers",
      onPressed: () {
        debugPrint("Suppliers Import tapped");
      },
    ),
  ),
);

        }
      },
      itemBuilder:
          (context) => [
            const PopupMenuItem(
              value: 'manual',
              child: Row(
                children: [
                  Icon(Icons.add_circle_outline, color: Colors.teal, size: 20),
                  SizedBox(width: 8),
                  Text('Add Manual'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'import',
              child: Row(
                children: [
                  Icon(
                    Icons.file_upload_outlined,
                    color: Colors.teal,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Text('Import Sheet'),
                ],
              ),
            ),
          ],
      child: FloatingActionButton(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        onPressed: null,
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
