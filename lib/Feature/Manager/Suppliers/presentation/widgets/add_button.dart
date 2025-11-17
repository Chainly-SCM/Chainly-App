import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/import_suppliers_sheet.dart';
import 'package:flutter/material.dart';

class AddSupplierButton extends StatelessWidget {
  const AddSupplierButton({super.key});

  @override
  Widget build(BuildContext context) {
    //make it one only for import remove manual

    return PopupMenuButton<String>(
      offset: const Offset(0, -100),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      elevation: 6,
      onSelected: (String value) {
        if (value == 'import') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ImportingSupplierSheetScreen(),
            ),
          );
        }
      },
      itemBuilder: (context) => [
        const PopupMenuItem(
          value: 'import',
          child: Row(
            children: [
              Icon(Icons.file_upload_outlined, color: Colors.teal, size: 20),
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
