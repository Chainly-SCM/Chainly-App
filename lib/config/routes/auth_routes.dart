import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/forget_password_repo.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/feature/Auth/presentation/Forget_Password/verifyPasswordOtp.dart';
import 'package:chainly/feature/Auth/presentation/Intro/signup_role.dart';
import 'package:chainly/feature/Auth/presentation/SignUp/signup_password.dart';
import 'package:chainly/feature/Auth/presentation/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/token_storage.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/otp_cubit/otp_cubit.dart';

class AuthRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {



      case Routes.login:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => LoginCubit(
              getIt<LoginRepo>(),
              getIt<TokenStorage>(), // Add this
            ),
            child: LoginScreen(),
          ),
        );

      case Routes.signUpRole:
        return MaterialPageRoute(builder: (_) => SignUpRoleScreen());

      case Routes.signUpPersonalInfo:
        final args = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => SignUpPersonalInfoScreen(role: args ?? ''),
        );
      case Routes.signUpLocation:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => SignUpLocationScreen(
            role: args?['role'] ?? '',
            email: args?['email'] ?? '',
            fullName: args?['fullName'] ?? '',
            companyName: args?['companyName'] ?? '',
          ),
        );
      case Routes.signUpPassword:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SignUpCubit(getIt<SignUpRepo>()),
            child: Builder(
              builder: (context) => SignUpPasswordScreen(
                role: args?['role'] ?? '',
                email: args?['email'] ?? '',
                fullName: args?['fullName'] ?? '',
                companyName: args?['companyName'] ?? '',
                locationLatitude: args?['locationLatitude'] ?? 0.0,
                locationLongitude: args?['locationLongitude'] ?? 0.0,
              ),
            ),
          ),
        );
      case Routes.signUpConfirmation:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OtpCubit(getIt<OtpRepo>()),
            child: SignUpEmailConfirmationScreen(email: email),
          ),
        );

      case Routes.forgotPassword:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                ForgetPasswordCubit(getIt<ForgretPasswordRepo>()),
            child: ForgetPasswordScreen(),
          ),
        );
      case Routes.verifyPasswordOtp:
        final email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OtpCubit(getIt<OtpRepo>()),
            child: VerifyPasswordOtp(email: email),
          ),
        );
    }
    return null;
  }
}
