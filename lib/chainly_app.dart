import 'package:chainly/core/config/routes/app_router.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/splash/presentation/pages/splash_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChainlyApp extends StatelessWidget {
  const ChainlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
        onGenerateRoute: AppRouter().generateRoute,
        initialRoute: Routes.splash,
        home: const SplashScreen(),

        // Add fallback route in case of navigation issues
        onUnknownRoute: (settings) {
          return MaterialPageRoute(
            builder: (context) => Scaffold(
              appBar: AppBar(title: const Text('Route Not Found')),
              body: const Center(child: Text('Page not found')),
            ),
          );
        },
      ),
    );
  }
}
