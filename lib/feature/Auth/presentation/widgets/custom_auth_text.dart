part of 'package:chainly/feature/Auth/auth_imports.dart';

class CustomAuthText extends StatelessWidget {
  final String normalText;
  final String actionText;
  final VoidCallback onActionTap;

  const CustomAuthText({
    super.key,
    required this.normalText,
    required this.actionText,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          text: "$normalText ",
          style: AppTextStyles.Subtitle,
          children: [
            WidgetSpan(
              child: GestureDetector(
                onTap: onActionTap,
                child: Text(
                  actionText,
                  style: AppTextStyles.Subtitle.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
