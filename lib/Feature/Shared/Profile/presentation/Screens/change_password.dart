import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/utils/custom_password_field.dart';
// custom_text_field not needed: email is passed from previous screen
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_remote_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/repositories/profile_repository.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/cubit/change_password_cubit.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChangePasswordScreen extends StatefulWidget {
  final String? email;

  const ChangePasswordScreen({super.key, this.email});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _currentController;
  late final TextEditingController _newController;
  late final TextEditingController _confirmController;

  late final ChangePasswordCubit _cubit;
  Map<String, String>? _fieldErrors;

  @override
  void initState() {
    super.initState();
    _currentController = TextEditingController();
    _newController = TextEditingController();
    _confirmController = TextEditingController();

    final repo = ProfileRepository(
      ProfileRemoteDataSource(getIt<ApiService>()),
      ProfileLocalDataSource(),
    );
    _cubit = ChangePasswordCubit(repo);
  }

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    _cubit.close();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final email = widget.email ?? '';
    _cubit.changePassword(
      email: email.trim(),
      currentPassword: _currentController.text,
      newPassword: _newController.text,
      newPasswordConfirm: _confirmController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: Scaffold(
        body: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            verticalSpace(25),
            BackScreenHeader(context, text: "Change Password"),
            verticalSpace(16),
            BlocListener<ChangePasswordCubit, ChangePasswordState>(
              listener: (context, state) {
                if (state is ChangePasswordLoading) {
                  // clear previous errors when loading
                  setState(() {
                    _fieldErrors = null;
                  });
                  // optional: show loader or disable UI
                } else if (state is ChangePasswordSuccess) {
                  showCustomDialog(
                    context,
                    title: "Success",
                    message: 'Password changed successfully.',
                    isSuccess: true,
                    autoPopDialog: true,
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  );
                  // clear inline errors
                  setState(() {
                    _fieldErrors = null;
                  });
                } else if (state is ChangePasswordError) {
                  // If there are field-level errors, display them inline; otherwise show dialog
                  if (state.fieldErrors != null &&
                      state.fieldErrors!.isNotEmpty) {
                    setState(() {
                      _fieldErrors = state.fieldErrors;
                    });
                    // also call validate to show validators' messages where needed
                    _formKey.currentState?.validate();
                  } else {
                    showCustomDialog(
                      context,
                      title: "Error",
                      autoPopDialog: true,
                      message: state.message,
                      isSuccess: false,
                      onPressed: () {
                        Navigator.pop(context); // close dialog
                      },
                    );
                    setState(() {
                      _fieldErrors = null;
                    });
                  }
                }
              },
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Email comes from previous screen (profile) and is not editable here.
                    // If you want to show the email, uncomment the Text below.
                    // Text(widget.email ?? '', style: AppTextStyles.urbanist16()),
                    // verticalSpace(16),
                    CustomPasswordField(
                      controller: _currentController,
                      labelText: "Current Password",
                      serverErrorText: _fieldErrors?['currentPassword'],
                      validator: (v) => (v == null || v.isEmpty)
                          ? 'Enter current password'
                          : null,
                    ),
                    verticalSpace(20),
                    Text(
                      "Change Password",
                      style: AppTextStyles.urbanist18Bold(),
                    ),
                    verticalSpace(20),
                    CustomPasswordField(
                      controller: _newController,
                      labelText: "New Password",
                      serverErrorText: _fieldErrors?['newPassword'],
                      validator: (v) => (v == null || v.length < 6)
                          ? 'Password must be at least 6 chars'
                          : null,
                    ),
                    verticalSpace(16),
                    CustomPasswordField(
                      controller: _confirmController,
                      labelText: "Confirm New Password",
                      serverErrorText: _fieldErrors?['newPasswordConfirm'],
                      validator: (v) => (v != _newController.text)
                          ? 'Passwords do not match'
                          : null,
                    ),
                    verticalSpace(24),
                    BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
                      builder: (context, state) {
                        final isLoading = state is ChangePasswordLoading;
                        return CustomButton(
                          text: isLoading ? 'Saving...' : 'Confirm',
                          onPressed: () {
                            _submit();
                          },
                        );
                      },
                    ),
                    verticalSpace(14),
                    CustomAuthText(
                      normalText: "Forget Password?",
                      actionText: "Reset",
                      onActionTap: () {
                        // Reuse the same forget-password screen and logic from the auth flow.
                        // Pass the current email (if available) so the form can be prefilled.
                        Navigator.pushNamed(
                          context,
                          Routes.forgotPassword,
                          arguments: widget.email ?? '',
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
