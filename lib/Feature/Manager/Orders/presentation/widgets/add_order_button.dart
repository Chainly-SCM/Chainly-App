import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/screens/import_orders_sheet.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/import_suppliers_sheet.dart';

class AddOrderButton extends StatelessWidget {
  const AddOrderButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, -60),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      elevation: 6,
      onSelected: (value) {
        if (value == 'import') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ImportingOrderSheetScreen()),
          );
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'import',
          child: Row(
            children: [
              Icon(Icons.file_upload_outlined, color: Colors.teal, size: 20),
              SizedBox(width: 8),
              Text('Import Sheet', style: AppTextStyles.urbanist14Medium()),
            ],
          ),
        ),
      ],
      child: const FloatingActionButton(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        onPressed: null,
        child: Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
