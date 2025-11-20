part of 'package:chainly/Feature/Shared/Auth/auth_imports.dart';

class SignUpHeader extends StatelessWidget {
  const SignUpHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text("Sign Up", style: AppTextStyles.Title),
      ),
    );
  }
}
