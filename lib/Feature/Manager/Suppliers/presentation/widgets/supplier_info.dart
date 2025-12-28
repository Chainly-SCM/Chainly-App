import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/core/utils/location_viewer_screen.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/info_field.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/supplier_detail_model.dart';

class SupplierInfoWidget extends StatelessWidget {
  final SupplierDetail detail;

  const SupplierInfoWidget({super.key, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  AppImages.person,
                  height: 20,
                  width: 20,
                  color: Colors.black38,
                ),
                const SizedBox(width: 8),
                Text(
                  'Personal Information',
                  style: AppTextStyles.urbanist16Regular(color: Colors.black54),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Name field
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                detail.name,
                style: AppTextStyles.urbanist14Regular(),
              ),
            ),

            const SizedBox(height: 12),
            // Text(
            //   'Facility: ${detail.facilityType}',
            //   style: AppTextStyles.urbanist14Regular(color: Colors.black54),
            // ),
            // const SizedBox(height: 6),
            // Text(
            //   'Sector: ${detail.sector}',
            //   style: AppTextStyles.urbanist14Regular(color: Colors.black54),
            // ),
            // const SizedBox(height: 12),
            CustomButton(
              imagePath: AppImages.location,
              fontsize: 18,
              text: 'View location in map',
              onPressed: () {
                final lat = detail.latitude ?? 0.0;
                final lon = detail.longitude ?? 0.0;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LocationViewerScreen(
                      latitude: lat,
                      longitude: lon,
                      title: detail.name,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
