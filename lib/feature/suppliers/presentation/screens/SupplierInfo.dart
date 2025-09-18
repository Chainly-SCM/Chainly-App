import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/add_buttons_row.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/personal_info_card.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/supplies_card.dart';

class SupplierInfoScreen extends StatelessWidget {
  const SupplierInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            AppHeader(title: 'Supplier Info'),
            SizedBox(height: 20),
            AddButtonsRow(),
            SizedBox(height: 20),
            PersonalInfoCard(),
            SizedBox(height: 20),
            SuppliesCard(),
          ],
        ),
      ),
    );
  }
}
