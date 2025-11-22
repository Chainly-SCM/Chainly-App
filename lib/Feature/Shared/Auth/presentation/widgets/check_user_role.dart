import 'package:chainly/Core/helpers/exports.dart';
import 'package:flutter/material.dart';

enum UserRole { manager, customer }

/// Simple widget that lets the user choose between Manager and Customer.
///
/// This widget keeps its own internal selection state and provides a
/// lightweight global accessor (`CheckUserRole.selectedRole`) so other
/// parts of the login flow can read the currently selected role when
/// needed. It's intentionally small and dependency-free so it can be
/// replaced later with a more robust solution (e.g. passing the role
/// to the cubit on login).
class CheckUserRoleRow extends StatefulWidget {
  const CheckUserRoleRow({Key? key}) : super(key: key);

  /// Global accessor for the currently selected role.
  /// Defaults to `UserRole.manager` to match existing navigation
  /// (login_form passed "Manager" on sign-up navigation).
  static UserRole selectedRole = UserRole.manager;

  @override
  State<CheckUserRoleRow> createState() => _CheckUserRoleRowState();
}

class _CheckUserRoleRowState extends State<CheckUserRoleRow> {
  late UserRole role;

  @override
  void initState() {
    super.initState();
    role = CheckUserRoleRow.selectedRole;
  }

  void _onSelect(UserRole role) {
    setState(() {
      this.role = role;
      CheckUserRoleRow.selectedRole = role;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoleChip(
            label: 'Manager',
            selected: role == UserRole.manager,
            onTap: () => _onSelect(UserRole.manager),
            icon: AppImages.manager,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RoleChip(
            label: 'Customer',
            selected: role == UserRole.customer,
            onTap: () => _onSelect(UserRole.customer),
            icon: AppImages.customer,
          ),
        ),
      ],
    );
  }
}

class _RoleChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? icon;

  const _RoleChip({
    Key? key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.white;
    final textColor = selected ? AppColors.primary : AppColors.black;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
        decoration: BoxDecoration(
          // color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.borderGrey,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Image.asset(icon!, height: 18, width: 18),
              const SizedBox(width: 8),
            ],
            Text(
              label,
              style: AppTextStyles.urbanist14Medium(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
