import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/feature/Detection/data/repos/product_line_repo.dart';
import 'package:chainly/feature/Detection/data/repos/reports_repo.dart';
import 'package:chainly/feature/Detection/presentation/screens/camera_permission_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/one_insights_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/video_analysis_screen.dart';
import 'package:chainly/feature/Detection/presentation/widgets/analysis_complete.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/logic/cubit/video_analysis/video_analysis_cubit.dart';
import 'package:chainly/feature/Detection/presentation/screens/detection_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/product_line_screen.dart';
import 'package:chainly/feature/Detection/data/repos/video_analysis_repo.dart';

import '../../feature/Detection/logic/cubit/product_line/product_line_cubit.dart';
import 'package:chainly/feature/Detection/presentation/screens/allInsights.dart'
    as new_insights;
import 'package:chainly/feature/Detection/presentation/screens/allInsights.dart'
    as new_insights;

class DetectionRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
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
                  productionLineId: productionLineId, //
                ),
              ),
            ],
            child: VideoAnalysisScreen(productionLineId: productionLineId),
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
      case Routes.AnalysisComplete:
        final args = settings.arguments as Map<String, dynamic>;
        final state = args['state'];
        final productionLineId = args['productionLineId'] as int?;
        return MaterialPageRoute(
          builder: (_) => AnalysisComplete(
            state: state,
            productionLineId: productionLineId,
          ),
        );

      case Routes.allInsights:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ReportsCubit>(),
            child: const new_insights.AllInsightsScreen(),
          ),
          settings: settings,
        );

      case Routes.insightDetails:
        final reportId = settings.arguments as int?;
    
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => ReportsCubit(getIt<ReportsRepository>()),
            child: OneInsightsScreen(reportId: reportId),
          ),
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
                  productionLineId: productionLineId,
                ),
              ),
            ],
            child: CameraPermissionScreen(productionLineId: productionLineId),
          ),
        );
    }
    return null;
  }
}
