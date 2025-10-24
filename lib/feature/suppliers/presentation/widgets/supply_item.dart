import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/feature/suppliers/presentation/screens/all_Supplies_carbon.dart';
import 'package:flutter/material.dart';
import 'package:chainly/feature/suppliers/data/models/material_model.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/core/networking/api_service.dart';

Widget buildSupplyItem(String name, String carbon) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name.length > 20 ? name.substring(0, 20) + '...' : name,
            style: AppTextStyles.urbanist14Regular(),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.teal.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Image.asset(AppImages.eco, height: 14, width: 14),
                const SizedBox(width: 4),
                Text(
                  carbon,
                  style: AppTextStyles.urbanist14Regular(color: Colors.teal),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
