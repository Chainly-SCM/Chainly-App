import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/Supplies/presentation/screens/Supplies_screen.dart';
import 'package:chainly/feature/Supplies/presentation/screens/SupplyInfoScreen.dart';
import 'package:chainly/feature/Supplies/logic/all_supplies_cubit/all_materials_cubit.dart';
import 'package:chainly/feature/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/core/helpers/exports.dart';

class SuppliesRoutes {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
      case Routes.supplyInfo:
        final args = settings.arguments as Map<String, dynamic>;
        final int materialId = args['materialId'] as int;
        final String name = args['name'] as String;
        final String carbon = args['carbon'] as String;

        return MaterialPageRoute(
          builder: (_) => BlocProvider<SuppliersCubit>(
            create: (context) => SuppliersCubit(getIt<SuppliersRepository>()),
            child: SupplyInfoScreen(
              materialId: materialId,
              name: name,
              carbon: carbon,
            ),
          ),
        );
    }
  }
}
