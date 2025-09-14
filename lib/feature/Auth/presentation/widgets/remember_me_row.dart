part of 'package:chainly/feature/Auth/auth_imports.dart';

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
            const Text('Remember me', style: AppTextStyles.rememberMe),
          ],
        ),
        TextButton(
          onPressed: () {
            Navigator.pushNamed(context, Routes.forgotPassword);
          },
          child: const Text(
            'Forgot Password?',
            style: AppTextStyles.linkTextSemiBold,
          ),
        ),
      ],
    );
  }
}
