import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:chainly/Core/helpers/spcaing.dart';
import 'package:chainly/Core/utils/app_info_card.dart';
import 'package:chainly/Core/utils/back_screen_header.dart';
import 'package:chainly/Core/utils/info_rectangle.dart';
import 'package:chainly/Core/utils/profile_image_picker.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_remote_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/repositories/profile_repository.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/Screens/change_password.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/cubit/profile_cubit.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Core/di/dependency_injection.dart';
import 'package:dio/dio.dart';
import 'package:chainly/Core/helpers/show_custom_dialog.dart';
import 'package:chainly/Core/helpers/token_helper.dart';
import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/widgets/personal_info.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Core/helpers/ui_helpers.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final ProfileCubit cubit;

  @override
  void initState() {
    super.initState();
    final repo = ProfileRepository(
      ProfileRemoteDataSource(getIt<ApiService>()),
      ProfileLocalDataSource(),
    );
    cubit = ProfileCubit(repo);
    // fetch profile on first frame
    Future.microtask(() => cubit.fetchProfile());
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: RefreshIndicator(
        displacement: 50,
        backgroundColor: AppColors.primary,

        color: AppColors.white,
        onRefresh: () async {
          await cubit.fetchProfile();
        },
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BackScreenHeader(context, text: "Profile"),
                    verticalSpace(10),
                    Center(
                      child: BlocBuilder<ProfileCubit, ProfileState>(
                        builder: (context, state) {
                          String? imageUrl;
                          if (state is ProfileLoaded) {
                            final profile = state.profile;
                            imageUrl = profile.profilePicture.isNotEmpty
                                ? profile.profilePicture
                                : null; // rely on backend default image when absent
                          }

                          return ProfileImagePicker(
                            size: 150,
                            initialImageUrl: imageUrl,
                            // disable editing here: show the image but don't allow picking a new one
                            enableEditing: false,
                          );
                        },
                      ),
                    ),
                    verticalSpace(20),
                    BlocBuilder<ProfileCubit, ProfileState>(
                      builder: (context, state) {
                        if (state is ProfileLoading) {
                          return centeredCupertinoLoader();
                        }

                        String name = '—';
                        String company = '—';
                        String email = '—';
                        if (state is ProfileLoaded) {
                          final profile = state.profile;
                          name = profile.name;
                          company = profile.companyName;
                          email = profile.email;
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Info2Card(
                              cardValue1: name,
                              cardValue2: email,
                              cardTitle: "Personal Info",
                              imagePath: AppImages.person,
                            ),

                            verticalSpace(12),

                            AppInfoCard(
                              cardValue: company,
                              cardTitle: "Company’s Name",
                              imagePath: AppImages.factory,
                            ),
                          ],
                        );
                      },
                    ),
                    verticalSpace(20),
                    InfoButton(
                      text: "Change Password",
                      imagePath: AppImages.lock,
                      onTap: () {
                        final state = cubit.state;
                        final email = (state is ProfileLoaded)
                            ? state.profile.email
                            : '';
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ChangePasswordScreen(email: email),
                          ),
                        );
                      },
                    ),
                    verticalSpace(20),
                    CustomButton(
                      text: "Log Out",
                      imagePath: "assets/icons/logout.png",
                      onPressed: () async {
                        // Ask for confirmation first
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Logout'),
                            content: const Text(
                              'Are you sure you want to log out?',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(false),
                                child: const Text('Cancel'),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(true),
                                child: const Text('OK'),
                              ),
                            ],
                          ),
                        );

                        if (confirm != true) return;

                        // perform API logout
                        final api = getIt<ApiService>();
                        final token = await TokenHelper.getToken();

                        // Show loading dialog
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (_) =>
                              const Center(child: CupertinoActivityIndicator()),
                        );

                        try {
                          await api.post(
                            ApiConstants.logout,
                            data: {'token': token},
                          );

                          // Clear token and navigate to login (TokenHelper handles navigation)
                          await TokenHelper.logout(context);
                        } on DioException catch (e) {
                          // close loading dialog if open
                          try {
                            Navigator.of(context).pop();
                          } catch (_) {}

                          String extract(dynamic d) {
                            try {
                              if (d == null) return '';
                              if (d is String && d.trim().isNotEmpty) return d;
                              if (d is Map) {
                                if (d['message'] != null)
                                  return d['message'].toString();
                                if (d['error'] != null)
                                  return d['error'].toString();
                                if (d['detail'] != null)
                                  return d['detail'].toString();
                                if (d['errors'] != null)
                                  return extract(d['errors']);
                                for (final v in d.values) {
                                  if (v is String && v.isNotEmpty) return v;
                                  if (v is Map && v['message'] != null)
                                    return v['message'].toString();
                                }
                              }
                              if (d is List && d.isNotEmpty) {
                                final first = d.first;
                                if (first is Map) {
                                  if (first['description'] != null)
                                    return first['description'].toString();
                                  if (first['message'] != null)
                                    return first['message'].toString();
                                }
                                final strings = d.whereType<String>().toList();
                                if (strings.isNotEmpty)
                                  return strings.join('; ');
                              }
                            } catch (_) {}
                            return '';
                          }

                          final msg = extract(e.response?.data).isNotEmpty
                              ? extract(e.response?.data)
                              : (e.message ?? 'Logout failed');

                          showCustomDialog(
                            context,
                            title: 'Error',
                            message: msg,
                            isSuccess: false,
                            onPressed: () => Navigator.pop(context),
                          );
                        } catch (e) {
                          try {
                            Navigator.of(context).pop();
                          } catch (_) {}
                          showCustomDialog(
                            context,
                            title: 'Error',
                            message: e.toString(),
                            isSuccess: false,
                            onPressed: () => Navigator.pop(context),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
