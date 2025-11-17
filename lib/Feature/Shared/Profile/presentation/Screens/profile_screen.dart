import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/Theme/app_images.dart';
import 'package:chainly/Core/helpers/spcaing.dart';
import 'package:chainly/Core/utils/app_info_card.dart';
import 'package:chainly/Core/utils/back_screen_header.dart';
import 'package:chainly/Core/utils/info_rectangle.dart';
import 'package:chainly/Core/utils/profile_image_picker.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/logout_repo.dart';
import 'package:chainly/Feature/Shared/Auth/utils/logout_handler.dart';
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
                      onPressed: () {
                        handleLogout(context);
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
