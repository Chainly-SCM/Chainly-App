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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration:
            isSelected
                ? BoxDecoration(
                  color: Color(0xFFDAF1EE),
                  borderRadius: BorderRadius.circular(12),
                )
                : null,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 26,
              height: 26,
              color:
                  isSelected
                      ? AppColors.iconSelected
                      : AppColors.iconUnselected,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color:
                    isSelected
                        ? AppColors.iconSelected
                        : AppColors.iconUnselected,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
