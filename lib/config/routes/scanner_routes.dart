import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Scanner/logic/cubit/scanner_cubit.dart';
import 'package:chainly/feature/Scanner/presentation/screens/scanner_screen.dart';
import 'package:chainly/core/helpers/exports.dart';

class ScannerRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
         case Routes.codeScanner:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (_) => getIt<ScannerCubit>(),
            child: ScannerScreen(),
          ),
        );
    }
  }
}
