import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';

class ChainlyApp extends StatelessWidget {
  const ChainlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
      onGenerateRoute: AppRouter().generateRoute,
      initialRoute: Routes.onboarding,
    );
  }
}
