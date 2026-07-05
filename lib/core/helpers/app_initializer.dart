import 'dart:async';
import 'dart:developer' as developer;

import 'package:camera/camera.dart';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Global camera list for the application
List<CameraDescription> cameras = [];

/// Application initialization class
/// Handles all setup and initialization logic for the app
class AppInitializer {
  AppInitializer._();

  /// Initialize all app dependencies and services
  static Future<void> init() async {
    await _initCameras();
    _setupFlutterErrorHandling();
    await _initCache();
    await _checkLoginStatus();
    await _setupDependencyInjection();
    await _initScreenUtil();
  }

  /// Initialize available cameras
  static Future<void> _initCameras() async {
    try {
      cameras = await availableCameras();
      developer.log('Cameras initialized successfully');
    } catch (e) {
      developer.log('Camera initialization failed: $e');
      // Continue without cameras - not critical for app startup
    }
  }

  /// Setup Flutter framework error handling
  static void _setupFlutterErrorHandling() {
    FlutterError.onError = (FlutterErrorDetails details) {
      developer.log('Flutter Error: ${details.toString()}');
    };
  }

  /// Initialize cache helper
  static Future<void> _initCache() async {
    try {
      await CacheHelper.init();
      developer.log('CacheHelper initialized successfully');
    } catch (e) {
      developer.log('CacheHelper init failed: $e');
      throw AppInitializationException('CacheHelper initialization failed: $e');
    }
  }

  /// Check and set login status from secure token storage
  static Future<void> _checkLoginStatus() async {
    try {
      // Read token and remember-me flag from secure TokenStorage so login
      // survives app restarts when the user selected "remember me".
      final tokenStorage = TokenStorage();
      final token = await tokenStorage.getToken();
      final expiry = await tokenStorage.getTokenExpiry();
      final remember = await tokenStorage.getRememberMe();

      final hasValidToken = token != null && token.isNotEmpty;
      final notExpired = expiry == null || expiry.isAfter(DateTime.now());

      // Consider user logged in if there is a token and either it's not expired
      // or the user explicitly chose "remember me" at login.
      isLoggedIn = hasValidToken && (notExpired || remember);

      developer.log('Login status checked successfully: $isLoggedIn');
    } catch (e) {
      developer.log('Login status check failed: $e');
      isLoggedIn = false;
    }
  }

  /// Setup dependency injection with GetIt
  static Future<void> _setupDependencyInjection() async {
    try {
      await setupGetIt();
      developer.log('GetIt setup completed successfully');
    } catch (e) {
      developer.log('GetIt setup failed: $e');
      throw AppInitializationException('Dependency injection failed: $e');
    }
  }

  /// Initialize ScreenUtil for responsive design
  static Future<void> _initScreenUtil() async {
    try {
      await ScreenUtil.ensureScreenSize();
      developer.log('ScreenUtil initialized successfully');
    } catch (e) {
      developer.log('ScreenUtil init failed: $e');
      // Continue without ScreenUtil - not critical
    }
  }
}

/// Custom exception for app initialization errors
class AppInitializationException implements Exception {
  final String message;

  const AppInitializationException(this.message);

  @override
  String toString() => message;
}
