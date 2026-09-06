import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Customer/Home/Presentation/Screens/home_screen.dart';
import 'package:chainly/Feature/Customer/Notifications/presentation/screens/customer_notifications_screen.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/forget_password_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/Forget_Password/verifyPasswordOtp.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/Intro/signup_role.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/Intro/welcome_screen.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/SignUp/signup_password.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/login/login_screen.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/select_role_screen.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/order_cubit.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/screens/chat_bot_screen.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/allInsights.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/one_insights_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/camera_permission_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/product_line_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/detection_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/analysis_complete.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/forecasting_repo.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/insights_repo.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/Feature/Manager/Home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/screens/insights_drawer_screen.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/orders_repo.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/add_order_button.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/presentation/screens/scanner_screen.dart';
import 'package:chainly/Feature/Manager/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/Feature/Manager/Supplies/presentation/screens/Supplies_screen.dart';
import 'package:chainly/Feature/Manager/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:chainly/Feature/Shared/Nav_bar/customer_nav_bar.dart';
import 'package:chainly/Feature/Shared/Nav_bar/manager_nav_bar.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/Screens/profile_screen.dart';
import 'package:chainly/Feature/Shared/Onboarding/onboarding.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/Feature/splash/presentation/pages/splash_screen.dart';

class AppRouter {
  // Helper methods to reduce code duplication
  MaterialPageRoute _buildRoute(Widget child) =>
      MaterialPageRoute(builder: (_) => child);

  MaterialPageRoute _buildBlocRoute<T extends Cubit>(
    T Function() createCubit,
    Widget child,
  ) => MaterialPageRoute(
    builder: (_) => BlocProvider(create: (_) => createCubit(), child: child),
  );

  MaterialPageRoute _buildMultiBlocRoute(
    List<BlocProvider> providers,
    Widget child,
  ) => MaterialPageRoute(
    builder: (_) => MultiBlocProvider(providers: providers, child: child),
  );

  // Auth cubits factory
  LoginCubit _createLoginCubit() =>
      LoginCubit(getIt<LoginRepo>(), getIt<TokenStorage>());
  SignUpCubit _createSignUpCubit() => SignUpCubit(getIt<SignUpRepo>());
  OtpCubit _createOtpCubit() => OtpCubit(getIt<OtpRepo>());
  ForgetPasswordCubit _createForgetPasswordCubit() =>
      ForgetPasswordCubit(getIt<ForgretPasswordRepo>());

  // Manager home providers
  List<BlocProvider> _managerNavBarProviders() => [
    BlocProvider<ForecastingCubit>(
      create: (_) => ForecastingCubit(getIt<ForecastingRepo>()),
    ),
    BlocProvider<InsightsCubit>(
      create: (_) => InsightsCubit(getIt<InsightsRepo>()),
    ),
    BlocProvider<ReportsCubit>(create: (_) => getIt<ReportsCubit>()),
    BlocProvider<AllMaterialsCubit>(create: (_) => getIt<AllMaterialsCubit>()),
    BlocProvider<SuppliersCubit>(
      create: (_) => SuppliersCubit(getIt<SuppliersRepository>()),
    ),
    BlocProvider<ReportSummaryCubit>(
      create: (_) => getIt<ReportSummaryCubit>(),
    ),
    BlocProvider<ProductionLinesCubit>(
      create: (_) => getIt<ProductionLinesCubit>(),
    ),
    BlocProvider<ScannerCubit>(create: (_) => getIt<ScannerCubit>()),
    BlocProvider<OrdersCubit>(
      create: (_) => OrdersCubit(getIt<OrdersRepository>()),
    ),
  ];

  // Video analysis providers
  List<BlocProvider> _videoAnalysisProviders(int productionLineId) => [
    BlocProvider<ReportsCubit>(create: (_) => getIt<ReportsCubit>()),
    BlocProvider<VideoAnalysisCubit>(
      create: (_) => VideoAnalysisCubit(getIt<VideoAnalysisRepository>(), getIt<ReportsRepository>()),
    ),
  ];

  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Splash & Onboarding
      case Routes.splash:
        return _buildRoute(const SplashScreen());
      case Routes.onboarding:
        return _buildRoute(OnBoardingScreen());
      case Routes.welcomeScreen:
        return _buildRoute(WelcomeScreen());

      // Auth Routes
      case Routes.login:
        return _buildBlocRoute(_createLoginCubit, LoginScreen());
      case Routes.selectRole:
        return _buildRoute(const SelectRoleScreen());
      case Routes.signUpRole:
        return _buildRoute(SignUpRoleScreen());

      case Routes.signUpPersonalInfo:
        final (role, skipRole) = _parseSignUpArgs(settings.arguments);
        return _buildBlocRoute(
          _createSignUpCubit,
          SignUpPersonalInfoScreen(role: role, skipRoleStep: skipRole),
        );

      case Routes.signUpLocation:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildRoute(
          SignUpLocationScreen(
            role: args?['role'] ?? '',
            email: args?['email'] ?? '',
            fullName: args?['fullName'] ?? '',
            companyName: args?['companyName'] ?? '',
            skipRoleStep: args?['skipRoleStep'] == true,
          ),
        );

      case Routes.registerCustomer:
        final regArgs = settings.arguments as Map<String, dynamic>?;
        return _buildBlocRoute(
          _createSignUpCubit,
          SignUpPersonalInfoScreen(
            role: 'customer',
            skipRoleStep: regArgs?['skipRoleStep'] == true,
          ),
        );

      case Routes.signUpPassword:
        final args = settings.arguments as Map<String, dynamic>?;
        return _buildBlocRoute(
          _createSignUpCubit,
          SignUpPasswordScreen(
            role: args?['role']?.toString() ?? '',
            email: args?['email']?.toString() ?? '',
            fullName: args?['fullName']?.toString() ?? '',
            companyName: args?['companyName']?.toString(),
            locationLatitude: _toNullableDouble(args?['locationLatitude']),
            locationLongitude: _toNullableDouble(args?['locationLongitude']),
            phone: args?['phone']?.toString(),
            skipRoleStep: (args?['skipRoleStep'] == true),
          ),
        );

      case Routes.signUpConfirmation:
        final (email, skipRole) = _parseSignUpConfirmationArgs(
          settings.arguments,
        );
        return _buildBlocRoute(
          _createOtpCubit,
          SignUpEmailConfirmationScreen(email: email, skipRoleStep: skipRole),
        );

      case Routes.forgotPassword:
        return _buildBlocRoute(
          _createForgetPasswordCubit,
          ForgetPasswordScreen(initialEmail: settings.arguments as String?),
        );

      case Routes.verifyPasswordOtp:
        return _buildBlocRoute(
          _createOtpCubit,
          VerifyPasswordOtp(email: settings.arguments as String? ?? ''),
        );

      // Profile
      case Routes.profileScreen:
        return _buildRoute(const ProfileScreen());

      // Navigation bars
      case Routes.managerNavBar:
        return _buildMultiBlocRoute(_managerNavBarProviders(), ManagerNavBar());
      case Routes.customerNavBar:
        return _buildBlocRoute(
          () => OrdersCubit(getIt<OrdersRepository>()),
          const CustomerNavBar(),
        );

      // Customer routes
      case Routes.home:
        return _buildRoute(HomeScreen());
      case Routes.customerHome:
        return _buildRoute(const CustomerHomeScreen());
      case Routes.customerOrders:
        return _buildRoute(OrdersScreen(userRole: UserRole.customer));
      case Routes.customerNotifications:
        return _buildRoute(const CustomerNotificationsScreen());
      case Routes.customerProfile:
        return _buildRoute(const ProfileScreen());

      // Manager routes - Orders & Supplies
      case Routes.orders:
        return _buildBlocRoute(
          () => OrdersCubit(getIt<OrdersRepository>()),
          OrdersScreen(
            userRole: UserRole.manager,
            floatingActionButton: const AddOrderButton(),
          ),
        );
      case Routes.supplies:
        return _buildBlocRoute(
          () => getIt<AllMaterialsCubit>(),
          const SuppliesScreen(),
        );
      case Routes.suppliers:
        return _buildBlocRoute(
          () => SuppliersCubit(getIt<SuppliersRepository>()),
          SuppliersScreen(),
        );

      case Routes.supplyInfo:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildBlocRoute(
          () => SuppliersCubit(getIt<SuppliersRepository>()),
          SupplyInfoScreen(
            materialId: args['materialId'] as int,
            name: args['name'] as String,
            carbon: args['carbon'] as String,
          ),
        );

      // Detection routes
      case Routes.detection:
        return _buildRoute(DetectionScreen());
      case Routes.allrisingDemand:
        return _buildRoute(const AllRisingDemandsScreen());

      case Routes.videoAnalysis:
        final productionLineId =
            (settings.arguments as Map<String, dynamic>)['productionLineId']
                as int;
        return _buildMultiBlocRoute(
          _videoAnalysisProviders(productionLineId),
          VideoAnalysisScreen(
            productionLineId: productionLineId,
            reportsRepository: getIt<ReportsRepository>(),
          ),
        );

      case Routes.videoRecorder:
        final productionLineId =
            (settings.arguments as Map<String, dynamic>)['productionLineId']
                as int;
        return _buildMultiBlocRoute(
          _videoAnalysisProviders(productionLineId),
          CameraPermissionScreen(productionLineId: productionLineId),
        );

      case Routes.productLine:
        return _buildBlocRoute(
          () => ProductionLineCubit(getIt<ProductionLineRepo>()),
          const ProductionLineScreen(),
        );

      case Routes.analysisComplete:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
          AnalysisComplete(
            reportId: (args['reportId'] as int?) ?? 0,
            state: args['state'],
          ),
        );

      case Routes.allInsights:
        return _buildBlocRoute(
          () => getIt<ReportsCubit>(),
          AllInsightsScreen(),
        );

      case Routes.oneInsightDetails:
        final reportId = (settings.arguments as int?) ?? 1;
        return _buildBlocRoute(
          () => getIt<ReportsCubit>(),
          OneInsightsScreen(reportId: reportId),
        );

      // Scanner & ChatBot
      case Routes.codeScanner:
        return _buildBlocRoute(() => getIt<ScannerCubit>(), ScannerScreen());
      case Routes.chatBot:
        return _buildMultiBlocRoute([
          BlocProvider<OrderCubit>(create: (_) => getIt<OrderCubit>()),
          BlocProvider<ReportSummaryCubit>(
            create: (_) => getIt<ReportSummaryCubit>(),
          ),
        ], ChatBotScreen());

      // Insights drawer
      case Routes.insights_at_drawer:
        final selectedLineId =
            (settings.arguments as Map<String, dynamic>?)?['productionLineId']
                as int?;
        return _buildMultiBlocRoute([
          BlocProvider<ProductionLinesCubit>(
            create: (_) => getIt<ProductionLinesCubit>(),
          ),
          BlocProvider<ReportSummaryCubit>(
            create: (_) => getIt<ReportSummaryCubit>(),
          ),
        ], InsightsScreenAtDrawer(productionLineId: selectedLineId));

      default:
        return _buildRoute(
          Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  // Helper functions
  (String, bool) _parseSignUpArgs(dynamic args) {
    if (args is String) return (args, false);
    if (args is Map<String, dynamic>)
      return (args['role']?.toString() ?? '', args['skipRoleStep'] == true);
    return ('', false);
  }

  (String, bool) _parseSignUpConfirmationArgs(dynamic args) {
    if (args is String) return (args, false);
    if (args is Map<String, dynamic>)
      return (args['email']?.toString() ?? '', args['skipRoleStep'] == true);
    return ('', false);
  }

  double? _toNullableDouble(dynamic value) {
    if (value == null) return null;
    if (value is double) return value;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value);
    return null;
  }
}
