import 'package:flutter_dotenv/flutter_dotenv.dart';

enum AppFlavor { development, production }

class FlavorConfig {
  static late FlavorConfig _instance;

  final AppFlavor flavor;
  final String appName;
  final String sentryDsn;
  final String baseUrl;
  final bool enableLogging;
  final double sentryTraceSampleRate;
  final double sentryProfileSampleRate;
  final bool sendDefaultPii;
  final String environment;
  final String appVersion;
  final String buildNumber;

  FlavorConfig({
    required this.flavor,
    required this.appName,
    required this.sentryDsn,
    required this.baseUrl,
    required this.enableLogging,
    required this.sentryTraceSampleRate,
    required this.sentryProfileSampleRate,
    required this.sendDefaultPii,
    required this.environment,
    required this.appVersion,
    required this.buildNumber,
  });

  static FlavorConfig get instance => _instance;

  static void setInstance(FlavorConfig config) {
    _instance = config;
  }

  static FlavorConfig? tryInstance() {
    try {
      return _instance;
    } catch (e) {
      return null;
    }
  }

  bool get isDevelopment => flavor == AppFlavor.development;
  bool get isProduction => flavor == AppFlavor.production;

  /// Factory constructor for development flavor
  /// Loads values from environment variables
  factory FlavorConfig.development() {
    return FlavorConfig(
      flavor: AppFlavor.development,
      appName: dotenv.env['app_name'] ?? 'Chainly (Dev)',
      sentryDsn: dotenv.env['sentryDsn'] ?? '',
      baseUrl: dotenv.env['base_url'] ?? 'https://dev-api.example.com',
      enableLogging: dotenv.env['enable_logging']?.toLowerCase() == 'true',
      sentryTraceSampleRate: 1.0, // Log everything in dev
      sentryProfileSampleRate: 1.0,
      sendDefaultPii: false,
      environment: dotenv.env['app_environment'] ?? 'development',
      appVersion: dotenv.env['app_version'] ?? '1.0.0',
      buildNumber: dotenv.env['build_number'] ?? '1',
    );
  }

  /// Factory constructor for production flavor
  /// Loads values from environment variables
  factory FlavorConfig.production() {
    return FlavorConfig(
      flavor: AppFlavor.production,
      appName: dotenv.env['app_name'] ?? 'Chainly',
      sentryDsn: dotenv.env['sentryDsn'] ?? '',
      baseUrl: dotenv.env['base_url'] ?? 'https://api.chainly.app',
      enableLogging: false, // Disable detailed logs in production
      sentryTraceSampleRate: 0.1, // Sample 10% in production
      sentryProfileSampleRate: 0.05,
      sendDefaultPii: false, // GDPR compliance
      environment: dotenv.env['app_environment'] ?? 'production',
      appVersion: dotenv.env['app_version'] ?? '1.0.0',
      buildNumber: dotenv.env['build_number'] ?? '1',
    );
  }
}
