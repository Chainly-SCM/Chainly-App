import 'package:chainly/config/token_storage.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/forget_password_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/feature/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/feature/Auth/logic/cubits/Sign_up_cubit/sign_up_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/forget_password/forget_password_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/login/login_cubit.dart';
import 'package:chainly/feature/Auth/logic/cubits/otp_cubit/otp_cubit.dart';
import 'package:chainly/feature/Insights/data/repos/report_summary_repo.dart';
import 'package:chainly/feature/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/feature/Scanner/data/repos/orders_repository.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Supplies/data/repos/materials_repository.dart';
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/feature/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/feature/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/feature/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/data/repos/video_analysis_repo.dart';
import 'package:chainly/feature/Detection/data/services/video_analysis_service.dart';
import 'package:chainly/feature/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/home/data/repos/forecasting_repo.dart';
import 'package:chainly/feature/home/data/repos/insights_repo.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  // Clear any previous registrations (useful for hot reload)
  await getIt.reset();
  // dio and api service
  getIt.registerLazySingleton(() => Dio());
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));

  // register repo and cubit
  getIt.registerLazySingleton<SignUpRepo>(
    () => SignUpRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => SignUpCubit(getIt<SignUpRepo>()));

  //otp repo and cubit
  getIt.registerLazySingleton<OtpRepo>(() => OtpRepo(getIt<ApiService>()));
  getIt.registerFactory(() => OtpCubit(getIt<OtpRepo>()));

  //login repo and cubit
  getIt.registerLazySingleton<LoginRepo>(() => LoginRepo(getIt<ApiService>()));
  getIt.registerFactory(
    () => LoginCubit(getIt<LoginRepo>(), getIt<TokenStorage>()),
  );
  //forget password repo and cubit
  getIt.registerLazySingleton<ForgretPasswordRepo>(
    () => ForgretPasswordRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(
    () => ForgetPasswordCubit(getIt<ForgretPasswordRepo>()),
  );

  //token
  getIt.registerLazySingleton<TokenStorage>(() => TokenStorage());
  getIt.registerLazySingleton<VideoAnalysisApiService>(
    () => VideoAnalysisApiService(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<VideoAnalysisRepository>(
    () => VideoAnalysisRepository(getIt<VideoAnalysisApiService>()),
  );
  getIt.registerFactory(
    () => VideoAnalysisCubit(getIt<VideoAnalysisRepository>()),
  );

  //Production line feature
  getIt.registerLazySingleton<ProductionLineRepo>(
    () => ProductionLineRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ProductionLineCubit(getIt<ProductionLineRepo>()));

  //Reports feature
  getIt.registerLazySingleton<ReportsRepository>(
    () => ReportsRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ReportsCubit(getIt<ReportsRepository>()));

  //Forcasting feature
  getIt.registerLazySingleton<ForecastingRepo>(
    () => ForecastingRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ForecastingCubit(getIt<ForecastingRepo>()));
  //=====================Drawer Feature============================
  //Scanner feature
  getIt.registerLazySingleton<ScannerRepository>(
    () => ScannerRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ScannerCubit(getIt<ScannerRepository>()));

  //insights at home
  getIt.registerLazySingleton<InsightsRepo>(
    () => InsightsRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => InsightsCubit(getIt<InsightsRepo>()));
  //supplies feature
  getIt.registerLazySingleton<MaterialsRepository>(
    () => MaterialsRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => AllMaterialsCubit(getIt<MaterialsRepository>()));

  getIt.registerLazySingleton<SuppliersRepository>(
    () => SuppliersRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => SuppliersCubit(getIt<SuppliersRepository>()));
  //insights at home
  getIt.registerLazySingleton<ReportSummaryRepo>(
    () => ReportSummaryRepo(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ReportSummaryCubit(getIt<ReportSummaryRepo>()));

  //for product line at insights screen
  getIt.registerFactory(
    () => ProductionLinesCubit(getIt<ProductionLineRepo>()),
  );
  //Scanner feature
  getIt.registerLazySingleton<ScannerRepository>(
    () => ScannerRepository(getIt<ApiService>()),
  );
  getIt.registerFactory(() => ScannerCubit(getIt<ScannerRepository>()));

  print('GetIt initialized with:');
  print('- Dio: ${getIt.isRegistered<Dio>()}');
  print('- ApiService: ${getIt.isRegistered<ApiService>()}');
}
