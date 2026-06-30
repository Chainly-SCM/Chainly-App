// widgets/production_line_selector.dart
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductionLineSelectorCard extends StatelessWidget {
  static final ProductLine _allProductionLine = ProductLine(
    id: -1,
    lineName: 'All',
    description: 'All production lines',
  );

  final ProductLine? selectedProductLine;
  final Function(ProductLine?) onProductLineSelected;
  final VoidCallback? onRetry;

  const ProductionLineSelectorCard({
    super.key,
    required this.selectedProductLine,
    required this.onProductLineSelected,
    this.onRetry,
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

          BlocBuilder<ProductionLinesCubit, ProductionLinesState>(
            builder: (context, state) {
              if (state is ProductionLinesLoading) {
                return _buildLoadingDropdown();
              } else if (state is ProductionLinesError) {
                return _buildErrorDropdown(context, state.message);
              } else if (state is ProductionLinesLoaded) {
                return _buildDropdown(state.productLines);
              }
              return _buildEmptyDropdown();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingDropdown() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: centeredCupertinoLoader(),
    );
  }

  Widget _buildErrorDropdown(BuildContext context, String message) {
    return AppErrorWidget.fromError(
      error: message,
      onRetry: () {
        context.read<ProductionLinesCubit>().fetchProductionLines();
        onRetry?.call();
      },
      compact: true,
    );
  }

  Widget _buildEmptyDropdown() {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: AppColors.primary, size: 20),
          horizontalSpace(8),
          Text(
            'No production lines available',
            style: AppTextStyles.urbanist16Regular(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(List<ProductLine> productLines) {
    final options = <ProductLine>[_allProductionLine, ...productLines]
        .fold<List<ProductLine>>([], (acc, line) {
          if (acc.any((item) => item.id == line.id)) {
            return acc;
          }
          return [...acc, line];
        });

    final selectedId = selectedProductLine?.id;
    final ProductLine effectiveValue = options.firstWhere(
      (line) => line.id == selectedId,
      orElse: () => _allProductionLine,
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(16),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<ProductLine>(
          dropdownStyleData: DropdownStyleData(
            maxHeight: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
            ),
            scrollbarTheme: ScrollbarThemeData(
              radius: const Radius.circular(40),
              thickness: WidgetStateProperty.all(6),
              thumbVisibility: WidgetStateProperty.all(true),
            ),
          ),
          isExpanded: true,
          value: effectiveValue,
          hint: Text(
            "Select Production Line",
            style: AppTextStyles.urbanist16Regular(color: Colors.grey),
          ),
          items: options.map((ProductLine line) {
            return DropdownMenuItem<ProductLine>(
              value: line,
              child: Text(
                line.lineName,
                style: AppTextStyles.urbanist16Regular(),
              ),
            );
          }).toList(),
          onChanged: onProductLineSelected,
        ),
      ),
    );
  }
}
