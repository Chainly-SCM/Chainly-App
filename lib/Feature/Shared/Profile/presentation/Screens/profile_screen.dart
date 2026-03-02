import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/utils/screen_header.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_local_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/datasources/profile_remote_datasource.dart';
import 'package:chainly/Feature/Shared/Profile/data/repositories/profile_repository.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/cubit/profile_cubit.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/widgets/shared_profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
                    const SharedProfile(),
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
