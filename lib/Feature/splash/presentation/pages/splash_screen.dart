import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/config/cache/cache_const.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
    _navigateToNext();
  }

  void _initializeAnimation() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.forward();
  }

  void _navigateToNext() {
    Future.delayed(const Duration(seconds: 3), () async {
      if (!mounted) return;

      final seen =
          CacheHelper.getBool(key: CacheConstants.onboardingSeen) ?? false;

      if (!seen) {
        Navigator.of(context).pushReplacementNamed(Routes.onboarding);
        return;
      }

      // Onboarding already seen: navigate based on login status and role
      final role = CacheHelper.getString(key: CacheConstants.userRole);

      if (isLoggedIn) {
        if (role != null && role.toLowerCase() == 'customer') {
          Navigator.of(context).pushReplacementNamed(Routes.customerNavBar);
        } else {
          Navigator.of(context).pushReplacementNamed(Routes.managerNavBar);
        }
      } else {
        Navigator.of(context).pushReplacementNamed(Routes.welcomeScreen);
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo/Image
                Image.asset(
                      'assets/images/splash.png',
                      width: 200,
                      height: 200,
                      fit: BoxFit.contain,
                    )
                    .animate(onPlay: (controller) => controller.repeat())
                    .shimmer(duration: 1500.ms, delay: 500.ms),

                const SizedBox(height: 40),

                // App Name with animation
                Text(
                      'Chainly',
                      style: AppTextStyles.urbanist32Bold(
                        color: Colors.black87,
                      ),
                    )
                    .animate()
                    .slideY(begin: 0.5, end: 0, duration: 800.ms)
                    .fadeIn(duration: 800.ms),

                const SizedBox(height: 12),

                // Subtitle with animation
                Text(
                      'Supply Chain Management',
                      style: AppTextStyles.urbanist16Regular(
                        color: Colors.black54,
                      ),
                    )
                    .animate()
                    .slideY(begin: 0.5, end: 0, duration: 800.ms, delay: 200.ms)
                    .fadeIn(duration: 800.ms),

                const SizedBox(height: 60),
                centeredCupertinoLoader().animate().fadeIn(
                  duration: 600.ms,
                  delay: 400.ms,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
