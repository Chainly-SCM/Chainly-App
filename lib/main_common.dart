import 'dart:async';
import 'dart:developer' as developer;

import 'package:chainly/chainly_app.dart';
import 'package:chainly/core/config/flavor_config.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/core/error_handling/error_utils.dart';
import 'package:chainly/core/helpers/app_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Common main function for all flavors
Future<void> mainCommon(AppFlavor flavor) async {
  // Load environment-specific .env file BEFORE creating FlavorConfig
  await _loadEnvironment(flavor);

  // Create flavor configuration after loading environment variables
  final flavorConfig = _createFlavorConfig(flavor);

  // Set flavor configuration
  FlavorConfig.setInstance(flavorConfig);

  // Initialize Sentry for error tracking
  await _initializeSentry(flavorConfig);
}

/// Load environment variables based on flavor
Future<void> _loadEnvironment(AppFlavor flavor) async {
  try {
    final envFile = flavor == AppFlavor.development
        ? '.env.development'
        : '.env.production';
    await dotenv.load(fileName: envFile);
    developer.log('Environment loaded: ${flavor.name}');
  } catch (e, stackTrace) {
    developer.log('Failed to load .env file: $e', stackTrace: stackTrace);
    // Continue anyway, some values might be set as defaults
  }
}

/// Create FlavorConfig after environment is loaded
FlavorConfig _createFlavorConfig(AppFlavor flavor) {
  if (flavor == AppFlavor.development) {
    return FlavorConfig.development();
  } else {
    return FlavorConfig.production();
  }
}

/// Initialize Sentry with flavor-specific settings
Future<void> _initializeSentry(FlavorConfig flavorConfig) async {
  // Get DSN from FlavorConfig (already loaded from .env)
  final sentryDsn = flavorConfig.sentryDsn;

  if (sentryDsn.isEmpty) {
    developer.log('Warning: Sentry DSN not configured');
    _runApp(flavorConfig);
    return;
  }

  await SentryFlutter.init((options) {
    options.dsn = sentryDsn;
    options.tracesSampleRate = flavorConfig.sentryTraceSampleRate;
    // ignore: deprecated_member_use,experimental_not_exported
    options.profilesSampleRate = flavorConfig.sentryProfileSampleRate;
    options.sendDefaultPii = flavorConfig.sendDefaultPii;
    options.environment = flavorConfig.environment;
    options.release = flavorConfig.appVersion;
    options.dist = flavorConfig.buildNumber;

    // Before send hook to scrub sensitive data and filter errors
    options.beforeSend = (event, hint) {
      // Filter out expected errors (network timeouts, etc.)
      if (event.exceptions?.isNotEmpty ?? false) {
        final exception = event.exceptions?.first.value;
        if (exception != null && ErrorHandler.isExpectedError(exception)) {
          return null; // Don't send to Sentry
        }
      }

      // Scrub sensitive data
      _scrubbingSensitiveData(event);

      return event;
    };

    // Ignore specific errors in production
    if (flavorConfig.isProduction) {
      options.ignoreErrors.addAll([
        'NetworkException',
        'SocketException',
        'TimeoutException',
      ]);
    }
  }, appRunner: () => _runApp(flavorConfig));
}

/// Scrub sensitive data from Sentry events
void _scrubbingSensitiveData(SentryEvent event) {
  // Remove sensitive headers
  if (event.request?.headers != null) {
    event.request!.headers.removeWhere((key, value) {
      return key.toLowerCase().contains('authorization') ||
          key.toLowerCase().contains('token') ||
          key.toLowerCase().contains('password');
    });
  }

  // Remove breadcrumbs with sensitive data
  event.breadcrumbs?.removeWhere((breadcrumb) {
    final data = breadcrumb.data ?? {};
    return data.containsKey('password') || data.containsKey('token');
  });
}

/// Main app runner with error handling
void _runApp(FlavorConfig flavorConfig) {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      try {
        await AppInitializer.init();
        runApp(const ChainlyApp());
        developer.log(
          'App started successfully in ${flavorConfig.environment} mode',
        );
      } on AppInitializationException catch (e) {
        developer.log('Initialization error: $e');

        // Always report initialization errors to Sentry
        await Sentry.captureException(
          e,
          hint: Hint.withMap({'severity': 'fatal'}),
        );

        runApp(ChainlyErrorApp(ErrorHandler.getUserMessage(e)));
      } catch (e, stackTrace) {
        developer.log('Critical error during app initialization: $e');
        developer.log('Stack trace: $stackTrace');

        await Sentry.captureException(e, stackTrace: stackTrace);
        runApp(
          ChainlyErrorApp(
            'Critical initialization error. Please restart the app.',
          ),
        );
      }
    },
    (error, stackTrace) {
      developer.log('Uncaught error: $error');
      developer.log('Stack trace: $stackTrace');

      // Only send to Sentry if not an expected error
      if (!ErrorHandler.isExpectedError(error)) {
        Sentry.captureException(
          error,
          stackTrace: stackTrace,
          hint: Hint.withMap({
            'severity': ErrorHandler.getErrorSeverity(error),
            'flavor': FlavorConfig.instance.environment,
          }),
        );
      }

      // Log expected errors locally for debugging
      if (flavorConfig.enableLogging) {
        developer.log('Expected error (not sent to Sentry): $error');
      }
    },
  );
}
