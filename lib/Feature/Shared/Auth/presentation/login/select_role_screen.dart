import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Config/routes/routes.dart';

class SelectRoleScreen extends StatefulWidget {
  const SelectRoleScreen({Key? key}) : super(key: key);

  @override
  State<SelectRoleScreen> createState() => _SelectRoleScreenState();
}

class _SelectRoleScreenState extends State<SelectRoleScreen> {
  String? selectedRole;

  void _onRoleSelected(String role) {
    setState(() => selectedRole = role);
  }

  void _onContinue() async {
    if (selectedRole == null) return;
    await CacheHelper.set(
      key: CacheConstants.userRole,
      value: selectedRole!.toLowerCase(),
    );

    // Navigate to login screen (replace this screen)
    Navigator.pushReplacementNamed(context, Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text('Who are you?', style: AppTextStyles.urbanist24Bold()),
              const SizedBox(height: 12),
              Text(
                'Choose your role to continue',
                style: AppTextStyles.urbanist16Regular(),
              ),
              const SizedBox(height: 24),

              RoleOption(
                role: 'Manager',
                iconPath: AppImages.manager,
                isSelected: selectedRole == 'Manager',
                onTap: () => _onRoleSelected('Manager'),
              ),
              const SizedBox(height: 12),
              RoleOption(
                role: 'Customer',
                iconPath: AppImages.customer,
                isSelected: selectedRole == 'Customer',
                onTap: () => _onRoleSelected('Customer'),
              ),

              const SizedBox(height: 20),
              CustomButton(text: 'Continue', onPressed: _onContinue),
            ],
          ),
        ),
      ),
    );
  }
}
