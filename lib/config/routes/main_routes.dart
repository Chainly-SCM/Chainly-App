import 'package:chainly/feature/Detection/presentation/screens/detection_screen.dart';
import 'package:chainly/feature/Supplies/presentation/screens/Supplies_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/nav_bar/nav_bar.dart';
import 'package:chainly/feature/home/presentation/screens/all_rising_demands.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/insights_cubit.dart/insights_cubit.dart';
import 'package:chainly/feature/home/data/repos/forecasting_repo.dart';
import 'package:chainly/feature/home/data/repos/insights_repo.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/feature/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/feature/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/core/helpers/exports.dart';

class MainRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
       case Routes.navBar:
        final email = settings.arguments as String? ?? '';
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
            ],
            child: NavBarScreen(),
          ),
        );
         //=======================main app Screens========================
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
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
        return MaterialPageRoute(builder: (_) => SuppliersScreen());
      case Routes.detection:
        return MaterialPageRoute(builder: (_) => DetectionScreen());

    }
  }
}
