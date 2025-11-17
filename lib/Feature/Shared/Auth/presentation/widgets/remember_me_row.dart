part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class RememberMeRow extends StatelessWidget {
  const RememberMeRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SizedBox(
              width: 24,
              height: 24,
              child: Checkbox(
                value: false,
                onChanged: (bool? newValue) {},
                activeColor: AppColors.primary,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            horizontalSpace(7),
            Text(
              'Remember me',
              style: AppTextStyles.urbanist16Regular(color: AppColors.black),
            ),
          ],
        ),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, Routes.forgotPassword);
          },
          child: Text(
            'Forgot Password?',
            style: AppTextStyles.urbanist16Bold(color: AppColors.primary),
          ),
        ),
      ],
    );
  }
}
