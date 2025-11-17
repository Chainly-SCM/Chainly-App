import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Core/networking/dio_client.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/forget_password_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/logout_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/Feature/Shared/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:chainly/Feature/Manager/ChatBot/data/repos/order_repository.dart';
import 'package:chainly/Feature/Manager/ChatBot/logic/order_cubit.dart';
import 'package:chainly/Feature/Manager/Insights/data/repos/report_summary_repo.dart';
import 'package:chainly/Feature/Manager/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Scanner/data/repos/orders_repository.dart';
import 'package:chainly/Feature/Manager/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/Feature/Manager/Supplies/data/repos/materials_repository.dart';
import 'package:chainly/Feature/Manager/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/Feature/Manager/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';

import 'package:chainly/Feature/Manager/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/reports_repo.dart';
import 'package:chainly/Feature/Manager/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/forecasting_repo.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/insights_repo.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/orders_repo.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/order_tracking_repo.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/order_tracking_cubit.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  await getIt.reset();

  // Dio and ApiService
  // register a single DioClient
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  // register ApiService using the DioClient from GetIt
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<DioClient>()));
  getIt.registerLazySingleton<TokenStorage>(() => TokenStorage());

  // Auth
  getIt.registerLazySingleton<SignUpRepo>(
    () => SignUpRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => SignUpCubit(getIt<SignUpRepo>()));

  getIt.registerLazySingleton<OtpRepo>(() => OtpRepo(getIt<ApiService>()));
  getIt.registerFactory(() => OtpCubit(getIt<OtpRepo>()));

  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt<ApiService>()));
  getIt.registerFactory(
    () => LoginCubit(getIt<LoginRepo>(), getIt<TokenStorage>()),
  );

  // Auth repository that contains actions like logout
  getIt.registerLazySingleton<LogoutRepo>(
    () => LogoutRepo(getIt<ApiService>(), getIt<TokenStorage>()),
  );

  getIt.registerLazySingleton<ForgretPasswordRepo>(
    () => ForgretPasswordRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(
    () => ForgetPasswordCubit(getIt<ForgretPasswordRepo>()),
  );

  // Video Analysis
  getIt.registerLazySingleton<VideoAnalysisRepository>(
    () => VideoAnalysisRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(
    () => VideoAnalysisCubit(
      getIt<VideoAnalysisRepository>(),
      getIt<ReportsRepository>(),
    ),
  );

  // Production line
  getIt.registerLazySingleton<ProductionLineRepo>(
    () => ProductionLineRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ProductionLineCubit(getIt<ProductionLineRepo>()));

  // Reports
  getIt.registerLazySingleton<ReportsRepository>(
    () => ReportsRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ReportsCubit(getIt<ReportsRepository>()));

  // Forecasting
  getIt.registerLazySingleton<ForecastingRepo>(
    () => ForecastingRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ForecastingCubit(getIt<ForecastingRepo>()));

  // Scanner
  getIt.registerLazySingleton<ScannerRepository>(
    () => ScannerRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ScannerCubit(getIt<ScannerRepository>()));

  // Insights
  getIt.registerLazySingleton<InsightsRepo>(
    () => InsightsRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => InsightsCubit(getIt<InsightsRepo>()));

  // Supplies
  getIt.registerLazySingleton<MaterialsRepository>(
    () => MaterialsRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => AllMaterialsCubit(getIt<MaterialsRepository>()));

  getIt.registerLazySingleton<SuppliersRepository>(
    () => SuppliersRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => SuppliersCubit(getIt<SuppliersRepository>()));

  getIt.registerLazySingleton<ReportSummaryRepo>(
    () => ReportSummaryRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ReportSummaryCubit(getIt<ReportSummaryRepo>()));

  // Chatbot - Order Tracking
  getIt.registerLazySingleton<OrderRepository>(
    () => OrderRepository(getIt<ApiService>()),
  );

  getIt.registerFactory<OrderCubit>(() => OrderCubit(getIt<OrderRepository>()));
  // Production Lines for insights
  getIt.registerFactory(
    () => ProductionLinesCubit(getIt<ProductionLineRepo>()),
  );
  //Orders feature
  getIt.registerLazySingleton<OrdersRepository>(
    () => OrdersRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => OrdersCubit(getIt<OrdersRepository>()));
  // Order tracking repository & cubit
  getIt.registerLazySingleton<OrderTrackingRepository>(
    () => OrderTrackingRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(
    () => OrderTrackingCubit(getIt<OrderTrackingRepository>()),
  );

  print('OrderCubit registered: ${getIt.isRegistered<OrderCubit>()}');
}
