import 'dart:async';
import 'dart:developer' as developer;

import 'package:chainly/chainly_app.dart';
import 'package:chainly/core/helpers/app_initializer.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:flutter/material.dart';

void main() {
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      try {
        await AppInitializer.init();
        runApp(const ChainlyApp());
        developer.log('App started successfully');
      } on AppInitializationException catch (e) {
        developer.log('Initialization error: $e');
        runApp(ChainlyErrorApp(e.toString()));
      } catch (e, stackTrace) {
        developer.log('Critical error during app initialization: $e');
        developer.log('Stack trace: $stackTrace');
        runApp(ChainlyErrorApp('Critical initialization error: $e'));
      }
    },
    (error, stackTrace) {
      developer.log('Uncaught error: $error');
      developer.log('Stack trace: $stackTrace');
    },
  );
 
}
