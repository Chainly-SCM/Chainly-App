import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:chainly/Core/helpers/spcaing.dart';
import 'package:chainly/Core/utils/app_info_card.dart';
import 'package:chainly/Core/utils/back_screen_header.dart';
import 'package:chainly/Core/utils/info_rectangle.dart';
import 'package:chainly/Core/utils/profile_image_picker.dart';
import 'package:chainly/Core/utils/screen_header.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/logout_repo.dart';
import 'package:chainly/Feature/Shared/Auth/utils/logout_handler.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/Config/cache/cache_const.dart';
import 'package:chainly/Config/cache/cache_helper.dart';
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
  bool? _cachedHasPhone;

  @override
  void initState() {
    super.initState();
    final localDs = ProfileLocalDataSource();
    final repo = ProfileRepository(
      ProfileRemoteDataSource(getIt<ApiService>()),
      localDs,
    );
    cubit = ProfileCubit(repo);

    // Prefer an explicit stored role (faster) to decide header immediately
    try {
      final role = CacheHelper.getString(key: CacheConstants.userRole);
      if (role != null && role.isNotEmpty) {
        _cachedHasPhone = role.toLowerCase().contains('customer');
      } else {
        // Fall back to cached profile lookup
        localDs
            .getProfile()
            .then((cached) {
              if (!mounted) return;
              setState(() {
                _cachedHasPhone = (cached?.phone?.isNotEmpty ?? false);
              });
            })
            .catchError((_) {
              // ignore cache errors and leave _cachedHasPhone as null
            });
      }
    } catch (_) {
      // If cache helper throws for any reason, fall back to profile lookup
      localDs
          .getProfile()
          .then((cached) {
            if (!mounted) return;
            setState(() {
              _cachedHasPhone = (cached?.phone?.isNotEmpty ?? false);
            });
          })
          .catchError((_) {});
    }

    // fetch profile on first frame (will update UI when complete)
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
                    // Prefer cached header for instant render; fall back to cubit state.
                    _cachedHasPhone != null
                        ? (_cachedHasPhone!
                              ? ScreenHeader(text: "Profile")
                              : BackScreenHeader(context, text: "Profile"))
                        : BlocBuilder<ProfileCubit, ProfileState>(
                            builder: (context, state) {
                              // Determine header based on profile data when available.
                              // If `phone` exists -> customer header, otherwise manager header.
                              if (state is ProfileLoaded) {
                                final hasPhone =
                                    state.profile.phone?.isNotEmpty ?? false;
                                return hasPhone
                                    ? ScreenHeader(text: "Profile")
                                    : BackScreenHeader(
                                        context,
                                        text: "Profile",
                                      );
                              }

                              // Default header while loading or on error
                              return BackScreenHeader(context, text: "Profile");
                            },
                          ),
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
                        String companyOrPhone = '—';
                        String email = '—';
                        bool hasPhone = false;
                        if (state is ProfileLoaded) {
                          final profile = state.profile;
                          name = profile.name;
                          email = profile.email;
                          // Prefer explicit cached role decision when available (fast),
                          // otherwise infer from the actual profile payload.
                          hasPhone =
                              _cachedHasPhone ??
                              (profile.phone?.isNotEmpty ?? false);
                          // If role indicates customer, we still want to show the phone slot
                          // even if it's empty; otherwise show companyName via contact.
                          companyOrPhone = hasPhone
                              ? (profile.phone ?? '')
                              : ((profile.contact.isNotEmpty)
                                    ? profile.contact
                                    : '—');
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Personal info card: name, email, and (for customers) phone as the 3rd value
                            InfoCard(
                              cardValue1: name,
                              cardValue2: email,
                              cardValue3: hasPhone
                                  ? (state is ProfileLoaded
                                        ? state.profile.phone
                                        : null)
                                  : null,
                              cardTitle: "Personal Info",
                              imagePath: AppImages.person,
                            ),

                            verticalSpace(12),

                            // For managers (no phone) show a separate company card.
                            if (!hasPhone) ...[
                              AppInfoCard(
                                cardValue: companyOrPhone,
                                cardTitle: "Company’s Name",
                                imagePath: AppImages.factory,
                              ),
                            ],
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
                      onPressed: () => handleLogout(context),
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
