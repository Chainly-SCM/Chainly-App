import 'package:chainly/chainly_app.dart';
import 'package:chainly/Config/cache/cache_const.dart';
import 'package:chainly/Config/cache/cache_helper.dart';
import 'package:chainly/Core/di/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:developer' as developer;
import 'dart:async';
import 'package:camera/camera.dart';

List<CameraDescription> cameras = [];

void main() {
  // Catch all uncaught errors
  runZonedGuarded(
    () async {
      try {
        WidgetsFlutterBinding.ensureInitialized();
        WidgetsFlutterBinding.ensureInitialized();

        try {
          cameras = await availableCameras();
        } catch (e) {
          print('Error: $e');
        }

        // Add error handling for Flutter framework errors
        FlutterError.onError = (FlutterErrorDetails details) {
          developer.log('Flutter Error: ${details.toString()}');
        };

        // Initialize step by step with individual error handling
        try {
          await CacheHelper.init();
          developer.log('CacheHelper initialized successfully');
        } catch (e) {
          developer.log('CacheHelper init failed: $e');
          runApp(ErrorApp('CacheHelper initialization failed: $e'));
          return;
        }

        try {
          await checkLoginStatus();
          developer.log('Login status checked successfully');
        } catch (e) {
          developer.log('Login status check failed: $e');
          isLoggedIn = false; // Default value
        }

        try {
          await setupGetIt();
          developer.log('GetIt setup completed successfully');
        } catch (e) {
          developer.log('GetIt setup failed: $e');
          // Show error app if dependency injection fails
          runApp(ErrorApp('Dependency injection failed: $e'));
          return;
        }

        try {
          await ScreenUtil.ensureScreenSize();
          developer.log('ScreenUtil initialized successfully');
        } catch (e) {
          developer.log('ScreenUtil init failed: $e');
          // Continue without ScreenUtil
        }

        runApp(const ChainlyApp());
        developer.log('App started successfully');
      } catch (e, stackTrace) {
        developer.log('Critical error during app initialization: $e');
        developer.log('Stack trace: $stackTrace');
        runApp(ErrorApp('Critical initialization error: $e'));
      }
    },
    (error, stackTrace) {
      developer.log('Uncaught error: $error');
      developer.log('Stack trace: $stackTrace');
    },
  );
}

checkLoginStatus() async {
  String? token = await CacheHelper.getSecureData(
    key: CacheConstants.userToken,
  );
  if (token != null && token.isNotEmpty) {
    isLoggedIn = true;
  } else {
    isLoggedIn = false;
  }
}

class ErrorApp extends StatelessWidget {
  final String error;

  const ErrorApp(this.error, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red.shade50,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 80, color: Colors.red),
                const SizedBox(height: 24),
                const Text(
                  'Chainly App Error',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Something went wrong during app startup:',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    error,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.black87,
                      fontFamily: 'monospace',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Please contact support or try reinstalling the app.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
