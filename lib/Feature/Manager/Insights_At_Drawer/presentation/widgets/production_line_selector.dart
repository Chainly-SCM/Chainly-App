// widgets/production_line_selector.dart
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';

class ProductionLineSelectorCard extends StatelessWidget {
  final List<ProductLine> productLines;
  final ProductLine? selectedProductLine;
  final Function(ProductLine?) onProductLineSelected;

  const ProductionLineSelectorCard({
    super.key,
    required this.productLines,
    required this.selectedProductLine,
    required this.onProductLineSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.black100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ──────────────────────────────────────────
          Row(
            children: [
              Image.asset(
                AppImages.company,
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
              horizontalSpace(8),
              Text(
                'Production Line',
                style: AppTextStyles.fontTaglineMedium(
                  color: AppColors.black600,
                ),
              ),
            ],
          ),
          verticalSpace(10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.greyLight,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(16),
            ),
            child: DropdownButton<ProductLine>(
              dropdownColor: AppColors.white,
              value: selectedProductLine,
              isExpanded: true,
              underline: const SizedBox(), // Remove default underline
              icon: const Icon(Icons.arrow_drop_down, color: Colors.grey),
              items: productLines.map((ProductLine line) {
                return DropdownMenuItem<ProductLine>(
                  value: line,
                  child: Text(
                    line.lineName,
                    style: AppTextStyles.urbanist16Regular(),
                  ),
                );
              }).toList(),
              onChanged: onProductLineSelected,
              hint: Text(
                "Select Production Line",
                style: AppTextStyles.urbanist16Regular(color: Colors.grey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
