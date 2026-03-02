import 'package:chainly/Feature/Shared/utils/search_widget.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../screens/filter_screen.dart';

class SearchFilterRow extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String?>? onSearchChanged;
  final ValueChanged<String?>? onFilterApplied;

  const SearchFilterRow({
    super.key,
    this.controller,
    this.onSearchChanged,
    this.onFilterApplied,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SearchBarWidget(
            searchOnText: "Search orders...",
            controller: controller,
            onSearchChanged: (value) => onSearchChanged?.call(value),
          ),
        ),
        const SizedBox(width: 10),
        buildIconButton(
          onTap: () async {
            final selected = await Navigator.push<String?>(
              context,
              MaterialPageRoute(builder: (_) => const FilterScreen()),
            );
            if (selected != null) onFilterApplied?.call(selected);
          },
          iconPath: AppImages.filterSVG,
        ),
      ],
    );
  }

  Widget buildIconButton({
    VoidCallback? onTap,
    required String iconPath,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.black50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: SizedBox(
            height: 20,
            width: 20,
            child: SvgPicture.asset(
              iconPath,
              color: color ?? Colors.black,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    );
  }
}
