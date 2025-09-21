import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/presentation/screens/all_rising_demands.dart';

class DemandRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
         //demand forcasting at home screen
      case Routes.allrisingDemand:
        return MaterialPageRoute(
          builder: (_) => const AllRisingDemandsScreen(),
        );




      default:
        return null;
    }
  }
}