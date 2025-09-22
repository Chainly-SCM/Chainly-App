import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/suppliers/presentation/screens/ImportingSheet.dart';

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
            MaterialPageRoute(
              builder: (_) => ImportingSheetScreen(
                title: "Import Orders Sheet",
                buttonText: "Import Orders",
                onPressed: () {
                  debugPrint("Orders Import tapped");
                },
              ),
            ),
          );
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem(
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
      // هنا مش محتاج onPressed فاضي
      child: const FloatingActionButton(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(18)),
        ),
        onPressed: null, // أو سيبه null
        child: Icon(Icons.add, size: 30, color: Colors.white),
      ),
    );
  }
}
