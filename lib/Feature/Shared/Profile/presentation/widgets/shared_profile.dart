import 'package:chainly/Feature/Shared/utils/info_field.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/app_info_card.dart';
import 'package:chainly/Feature/Shared/utils/info_rectangle.dart';
import 'package:chainly/Feature/Shared/utils/profile_image_picker.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/Screens/change_password.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/cubit/profile_cubit.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/widgets/personal_info.dart';
import 'package:chainly/Feature/Shared/Auth/utils/logout_handler.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SharedProfile extends StatelessWidget {
  const SharedProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<ProfileCubit>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              String? imageUrl;
              if (state is ProfileLoaded) {
                final profile = state.profile;
                imageUrl = profile.profilePicture.isNotEmpty
                    ? profile.profilePicture
                    : null;
              }

              return ProfileImagePicker(
                size: 150,
                initialImageUrl: imageUrl,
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
              hasPhone = (profile.phone?.isNotEmpty ?? false);
              companyOrPhone = hasPhone
                  ? (profile.phone ?? '')
                  : ((profile.contact.isNotEmpty) ? profile.contact : '—');
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard(
                  cardValue1: name,
                  cardValue2: email,
                  cardValue3: hasPhone
                      ? (state is ProfileLoaded ? state.profile.phone : null)
                      : null,
                  cardTitle: "Personal Info",
                  imagePath: AppImages.person,
                ),

                verticalSpace(12),

                if (!hasPhone) ...[
                  AppInfoCard(
                    cardValue: companyOrPhone,
                    cardTitle: "Company’s Name",
                    imagePath: AppImages.factory,
                    children: [InfoField(text: companyOrPhone)],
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
            final email = (state is ProfileLoaded) ? state.profile.email : '';
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChangePasswordScreen(email: email),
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
    );
  }
}
