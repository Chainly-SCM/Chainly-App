import 'package:chainly/core/helpers/exports.dart';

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
    return AnimatedTap(
      onTap: onTap,
      scaleDown: 0.9,
      child: AnimatedContainer(
        duration: AppAnimations.fast,
        curve: AppAnimations.defaultCurve,
        width: 65,
        height: 65,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.turquoise100 : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.1 : 1.0,
              duration: AppAnimations.fast,
              curve: AppAnimations.snappyCurve,
              child: Image.asset(
                imagePath,
                width: 24,
                height: 24,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.iconUnselected,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: AppAnimations.fast,
              style: AppTextStyles.fontTiny().copyWith(
                color: isSelected
                    ? AppColors.primary
                    : AppColors.iconUnselected,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}
