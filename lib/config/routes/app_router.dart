import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Customer/Home/Presentation/Screens/home_screen.dart';
import 'package:chainly/Feature/Customer/Notifications/presentation/screens/customer_notifications_screen.dart';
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
import 'package:chainly/Feature/Manager/ChatBot/logic/order_cubit.dart';
import 'package:chainly/Feature/Manager/ChatBot/presentation/screens/chat_bot_screen.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/allInsights.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/one_insights_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/camera_permission_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/analysis_complete.dart';
import 'package:chainly/Feature/Manager/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights/presentation/screens/insights_screen.dart';
import 'package:chainly/Feature/Shared/Auth/presentation/widgets/select_role_screen.dart';
import 'package:chainly/Feature/Shared/Nav_bar/customer_nav_bar.dart';
import 'package:chainly/Feature/Shared/Nav_bar/manager_nav_bar.dart';
import 'package:chainly/Feature/Shared/Profile/presentation/Screens/profile_screen.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/presentation/screens/scanner_screen.dart';
import 'package:chainly/Feature/Manager/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/Feature/Manager/Supplies/presentation/screens/Supplies_screen.dart';
import 'package:chainly/Feature/Manager/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/product_line_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/detection_screen.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/forecasting_repo.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/insights_repo.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/Feature/Manager/Home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/Feature/Manager/Home/presentation/screens/home_screen.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Shared/Onboarding/onboarding.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/orders_repo.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Feature/Shared/Orders/presentation/screens/orders_screen.dart';
import 'package:chainly/Core/utils/enums.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/add_order_button.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (_) => OnBoardingScreen());
      case Routes.welcomeScreen:
        return MaterialPageRoute(builder: (_) => WelcomeScreen());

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

      case Routes.selectRole:
        return MaterialPageRoute(builder: (_) => const SelectRoleScreen());

      case Routes.signUpRole:
        return MaterialPageRoute(builder: (_) => SignUpRoleScreen());

      case Routes.signUpPersonalInfo:
        final args = settings.arguments;
        String roleArg = '';
        bool skipRoleStep = false;
        if (args is String) {
          roleArg = args;
        } else if (args is Map<String, dynamic>) {
          roleArg = args['role']?.toString() ?? '';
          skipRoleStep = args['skipRoleStep'] == true;
        }

        return MaterialPageRoute(
          builder: (_) => SignUpPersonalInfoScreen(
            role: roleArg,
            skipRoleStep: skipRoleStep,
          ),
        );

      case Routes.signUpLocation:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => SignUpLocationScreen(
            role: args?['role'] ?? '',
            email: args?['email'] ?? '',
            fullName: args?['fullName'] ?? '',
            companyName: args?['companyName'] ?? '',
            skipRoleStep: args?['skipRoleStep'] == true,
          ),
        );

      case Routes.registerCustomer:
        final regArgs = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SignUpCubit(getIt<SignUpRepo>()),
            child: SignUpPersonalInfoScreen(
              role: 'customer',
              skipRoleStep: regArgs?['skipRoleStep'] == true,
            ),
          ),
        );

      case Routes.signUpPassword:
        final args = settings.arguments as Map<String, dynamic>?;
        // safe conversion helper for nullable numeric values
        double? _toNullableDouble(dynamic value) {
          if (value == null) return null;
          if (value is double) return value;
          if (value is num) return value.toDouble();
          if (value is String) {
            return double.tryParse(value);
          }
          return null;
        }

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => SignUpCubit(getIt<SignUpRepo>()),
            child: Builder(
              builder: (context) => SignUpPasswordScreen(
                role: args?['role']?.toString() ?? '',
                email: args?['email']?.toString() ?? '',
                fullName: args?['fullName']?.toString() ?? '',
                companyName: args?['companyName']?.toString(),
                locationLatitude: _toNullableDouble(args?['locationLatitude']),
                locationLongitude: _toNullableDouble(
                  args?['locationLongitude'],
                ),
                phone: args?['phone']?.toString(),
                skipRoleStep: args is Map<String, dynamic>
                    ? (args['skipRoleStep'] == true)
                    : false,
              ),
            ),
          ),
        );

      case Routes.signUpConfirmation:
        final args = settings.arguments;
        String emailArg = '';
        bool skipRoleStepArg = false;
        if (args is String) {
          emailArg = args;
        } else if (args is Map<String, dynamic>) {
          emailArg = args['email']?.toString() ?? '';
          skipRoleStepArg = args['skipRoleStep'] == true;
        }

        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OtpCubit(getIt<OtpRepo>()),
            child: SignUpEmailConfirmationScreen(
              email: emailArg,
              skipRoleStep: skipRoleStepArg,
            ),
          ),
        );

      case Routes.forgotPassword:
        final args = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                ForgetPasswordCubit(getIt<ForgretPasswordRepo>()),
            child: ForgetPasswordScreen(initialEmail: args),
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

      case Routes.profileScreen:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case Routes.managerNavBar:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<ForecastingCubit>(
                create: (_) => ForecastingCubit(getIt<ForecastingRepo>()),
              ),
              BlocProvider<InsightsCubit>(
                create: (_) => InsightsCubit(getIt<InsightsRepo>()),
              ),
              BlocProvider<ReportsCubit>(create: (_) => getIt<ReportsCubit>()),
              BlocProvider<AllMaterialsCubit>(
                create: (_) => getIt<AllMaterialsCubit>(),
              ),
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
              //order cubit
              BlocProvider<OrdersCubit>(
                create: (context) => OrdersCubit(getIt<OrdersRepository>()),
              ),
            ],
            child: ManagerNavBar(),
          ),
        );

      case Routes.home:
        return MaterialPageRoute(builder: (_) => HomeScreen());
      //===================Orders==============================//
      case Routes.orders:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OrdersCubit(getIt<OrdersRepository>()),
            child: OrdersScreen(
              userRole: UserRole.manager,
              floatingActionButton: const AddOrderButton(),
            ),
          ),
        );
      case Routes.supplies:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AllMaterialsCubit>(
            create: (_) => getIt<AllMaterialsCubit>(),
            child: const SuppliesScreen(),
          ),
        );
      case Routes.suppliers:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<SuppliersCubit>(
            create: (context) => SuppliersCubit(getIt<SuppliersRepository>()),
            child: SuppliersScreen(),
          ),
        );
      case Routes.detection:
        return MaterialPageRoute(builder: (_) => DetectionScreen());

      //===================features==============================//
      //demand forcasting at home screen
      case Routes.allrisingDemand:
        return MaterialPageRoute(
          builder: (_) => const AllRisingDemandsScreen(),
        );
      //===================Supplies==============================//
      case Routes.supplyInfo:
        final args = settings.arguments as Map<String, dynamic>;
        final int materialId = args['materialId'] as int;
        final String name = args['name'] as String;
        final String carbon = args['carbon'] as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider<SuppliersCubit>(
            create: (context) => SuppliersCubit(getIt<SuppliersRepository>()),
            child: SupplyInfoScreen(
              materialId: materialId,
              name: name,
              carbon: carbon,
            ),
          ),
        );
      //===================Insights==============================//
      case Routes.insights:
        final args = settings.arguments as Map<String, dynamic>?;
        final int? selectedLineId = args != null
            ? args['productionLineId'] as int?
            : null;

        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<ProductionLinesCubit>(
                create: (_) => getIt<ProductionLinesCubit>(),
              ),
              BlocProvider<ReportSummaryCubit>(
                create: (_) => getIt<ReportSummaryCubit>(),
              ),
            ],
            child: InsightsScreen(productionLineId: selectedLineId),
          ),
        );
      //===================Scanner ==============================//

      case Routes.codeScanner:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ScannerCubit>(),
            child: ScannerScreen(),
          ),
        );
      //===================ChatBot ==============================//
      case Routes.chatBot:
        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<OrderCubit>(create: (_) => getIt<OrderCubit>()),
              BlocProvider<ReportSummaryCubit>(
                create: (_) => getIt<ReportSummaryCubit>(),
              ),
            ],
            child: ChatBotScreen(),
          ),
        );

      //===================Detection ==============================//
      //Video Analysis
      case Routes.videoAnalysis:
        final args = settings.arguments as Map<String, dynamic>;
        final productionLineId = args['productionLineId'] as int;

        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<ReportsCubit>(create: (_) => getIt<ReportsCubit>()),
              BlocProvider<VideoAnalysisCubit>(
                create: (_) => VideoAnalysisCubit(
                  getIt<VideoAnalysisRepository>(),
                  getIt<ReportsRepository>(),
                  productionLineId: productionLineId,
                ),
              ),
            ],
            child: VideoAnalysisScreen(
              productionLineId: productionLineId,
              reportsRepository: getIt<ReportsRepository>(),
            ),
          ),
        );

      case Routes.productLine:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) =>
                ProductionLineCubit(getIt<ProductionLineRepo>()),
            child: const ProductionLineScreen(),
          ),
        );
      case Routes.analysisComplete:
        final args = settings.arguments as Map<String, dynamic>;
        final reportId = (args['reportId'] as int?) ?? 0; // Handle null case
        final state = args['state'];
        return MaterialPageRoute(
          builder: (_) => AnalysisComplete(reportId: reportId, state: state),
        );

      case Routes.allInsights:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ReportsCubit>(),
            child: AllInsightsScreen(),
          ),
          settings: settings,
        );

      case Routes.oneInsightDetails:
        int? reportId;
        reportId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ReportsCubit>(),
            child: OneInsightsScreen(reportId: reportId),
          ),
          settings: settings,
        );

      case Routes.videoRecorder:
        final args = settings.arguments as Map<String, dynamic>;
        final productionLineId = args['productionLineId'] as int;

        return MaterialPageRoute(
          builder: (_) => MultiBlocProvider(
            providers: [
              BlocProvider<VideoAnalysisCubit>(
                create: (_) => VideoAnalysisCubit(
                  getIt<VideoAnalysisRepository>(),
                  getIt<ReportsRepository>(),
                  productionLineId: productionLineId,
                ),
              ),
            ],
            child: CameraPermissionScreen(productionLineId: productionLineId),
          ),
        );

      //=========================== Customer Screens =====================
      case Routes.customerNavBar:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OrdersCubit(getIt<OrdersRepository>()),
            child: const CustomerNavBar(),
          ),
        );
      case Routes.customerHome:
        return MaterialPageRoute(builder: (_) => const CustomerHomeScreen());
      case Routes.customerOrders:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => OrdersCubit(getIt<OrdersRepository>()),
            child: OrdersScreen(userRole: UserRole.customer),
          ),
        );
      case Routes.customerNotifications:
        return MaterialPageRoute(
          builder: (_) => const CustomerNotificationsScreen(),
        );
      case Routes.customerProfile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
    // This line ensures a Route is always returned
    // (should never be reached, but required for non-nullable return)
    // ignore: dead_code
    // throw Exception('No route defined for ${settings.name}');
  }
}

//final forecastCubit = context.read<ForecastingCubit>();
//final ordersCubit = context.watch<OrdersCubit>();
