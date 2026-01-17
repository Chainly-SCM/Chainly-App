import 'package:chainly/core/helpers/exports.dart';
import 'package:flutter_svg/svg.dart';

class NavItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const NavItem({
    super.key,
    required this.imagePath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 65,
        height: 65,
        decoration: isSelected
            ? BoxDecoration(
                color: AppColors.turquoise100,
                borderRadius: BorderRadius.circular(16),
              )
            : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 24,
              height: 24,
              color: isSelected ? AppColors.primary : AppColors.iconUnselected,
            ),
            const SizedBox(height: 4),
            Text(
              label.length > 8 ? '${label.substring(0, 8)}...' : label,
              style: AppTextStyles.fontTiny().copyWith(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.iconUnselected,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
