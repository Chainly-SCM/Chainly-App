import 'package:chainly/config/routes/auth_routes.dart';
import 'package:chainly/config/routes/main_routes.dart';
import 'package:chainly/config/routes/supplies_routes.dart';
import 'package:chainly/config/routes/insights_routes.dart';
import 'package:chainly/config/routes/detection_routes.dart';
import 'package:chainly/config/routes/scanner_routes.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Route<dynamic> generateRoute(RouteSettings settings) {
    final route = _tryHandlers(settings, [
      AuthRoutes.generate,
      MainRoutes.generate,
      SuppliesRoutes.generate,
      InsightsRoutes.generate,
      DetectionRoutes.generate,
      ScannerRoutes.generate,
    ]);

    return route ??
        MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
  }

  Route<dynamic>? _tryHandlers(
    RouteSettings settings,
    List<Route<dynamic>? Function(RouteSettings)> handlers,
  ) {
    for (final handler in handlers) {
      final result = handler(settings);
      if (result != null) return result;
    }
    return null;
  }
}
