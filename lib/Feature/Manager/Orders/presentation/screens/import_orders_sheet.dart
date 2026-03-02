import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/utils/screen_header.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/import_sheet_uploader.dart';
import 'package:chainly/Feature/Shared/utils/custom_tile.dart';

class ImportingOrderSheetScreen extends StatelessWidget {
  const ImportingOrderSheetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          verticalSpace(30),
          BackScreenHeader(context, text: "Import Order Sheet"),
          verticalSpace(20),
          CustomTile(
            title: "General Instructions",
            children: const [
              Text("➜ The file must be an Excel file (xlsx/xls)."),
              SizedBox(height: 8),
              Text("➜ Required columns (order is important):"),
              SizedBox(height: 8),
              Text("OrderId "),
              Text("Code "),
              Text("Email "),
            ],
          ),

          verticalSpace(20),
          CustomButton(
            text: "Import Sheet",

            onPressed: () {
              pickAndUploadFile(context);
            },
          ),
        ],
      ),
    );
  }

  // upload logic moved to widgets/import_sheet_uploader.dart
}
