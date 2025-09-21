import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Insights/presentation/screens/insights_screen.dart';
import 'package:chainly/feature/Insights/logic/production_line/production_line_cubit.dart';
import 'package:chainly/feature/Insights/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/core/helpers/exports.dart';

class InsightsRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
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
    }
  }
}
