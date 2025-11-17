part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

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
          style: AppTextStyles.urbanist16Regular(color: AppColors.grey),
          children: [
            WidgetSpan(
              child: GestureDetector(
                onTap: onActionTap,
                child: Text(
                  actionText,
                  style: AppTextStyles.urbanist16Bold(color: AppColors.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
