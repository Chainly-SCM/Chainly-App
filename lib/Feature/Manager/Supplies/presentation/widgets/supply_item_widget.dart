import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Supplies/data/models/materials/material_item.dart';

class SupplyItemWidget extends StatelessWidget {
  final MaterialItem item;

  const SupplyItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        Navigator.pushNamed(
          context,
          Routes.supplyInfo,
          arguments: {
            'materialId': item.id ?? 0,
            'name': item.name ?? 'Unknown',
            'carbon': item.carbonFootprint ?? '—',
          },
        );
      },

      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Name
            Expanded(
              child: Text(
                (item.name ?? 'Unknown').length > 20
                    ? '${(item.name ?? 'Unknown').substring(0, 20)}...'
                    : (item.name ?? 'Unknown'),
                style: AppTextStyles.body1Medium(
                  color: AppColors.black500,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),

            // Carbon badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.turquoise100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(AppImages.eco, height: 14, width: 14),
                  const SizedBox(width: 4),
                  Text(
                    item.carbonFootprint ?? '—',
                    style: AppTextStyles.body3Medium(
                      color: AppColors.turquoise500,
                      fontSize: 14,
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
