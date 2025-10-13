import 'package:chainly/config/token_storage.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Auth/auth_imports.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/forget_password_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/feature/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:chainly/feature/Auth/presentation/Forget_Password/verifyPasswordOtp.dart';
import 'package:chainly/feature/Auth/presentation/Intro/signup_role.dart';
import 'package:chainly/feature/Auth/presentation/Intro/welcome_screen.dart';
import 'package:chainly/feature/Auth/presentation/SignUp/signup_password.dart';
import 'package:chainly/feature/Auth/presentation/login/login_screen.dart';
import 'package:chainly/feature/ChatBot/logic/order_cubit.dart';
import 'package:chainly/feature/ChatBot/presentation/screens/chat_bot_screen.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/presentation/screens/allInsights.dart';
import 'package:chainly/feature/Detection/presentation/screens/one_insights_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/camera_permission_screen.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_complete.dart';
import 'package:chainly/feature/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/feature/Insights/presentation/screens/insights_screen.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Scanner/presentation/screens/scanner_screen.dart';
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/feature/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/feature/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/feature/Supplies/presentation/screens/Supplies_screen.dart';
import 'package:chainly/feature/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:chainly/feature/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/feature/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/Detection/presentation/screens/product_line_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/detection_screen.dart';
import 'package:chainly/feature/home/data/repos/forecasting_repo.dart';
import 'package:chainly/feature/home/data/repos/insights_repo.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/feature/home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/nav_bar/nav_bar.dart';
import 'package:chainly/feature/onboarding/onboarding.dart';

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
      case Routes.navBar:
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
              BlocProvider<OrderCubit>(create: (_) => getIt<OrderCubit>()),
            ],
            child: NavBarScreen(),
          ),
        );
      //main app screens - This should only be used when not in NavBar context
      case Routes.home:
        // Redirect to navBar instead of showing HomeScreen directly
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
              BlocProvider<OrderCubit>(create: (_) => getIt<OrderCubit>()),
            ],
            child: NavBarScreen(),
          ),
        );
      case Routes.orders:
        return MaterialPageRoute(builder: (_) => OrdersScreen());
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
