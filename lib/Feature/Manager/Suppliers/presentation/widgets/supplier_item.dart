import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/SupplierInfo.dart';

class SupplierItem extends StatelessWidget {
  final int id;
  final String name;
  final String distance;

  const SupplierItem({
    super.key,
    required this.id,
    required this.name,
    required this.distance,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SupplierInfoScreen(supplierId: id),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              //if length >20 ...
              name.length > 20 ? '${name.substring(0, 20)}...' : name,
              style: AppTextStyles.urbanist14Regular(),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Image.asset(
                    AppImages.location,
                    width: 16,
                    height: 16,
                    color: Colors.teal,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    distance,
                    style: AppTextStyles.urbanist14Regular(
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
