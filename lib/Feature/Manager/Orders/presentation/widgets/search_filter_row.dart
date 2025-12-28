import 'package:chainly/Core/utils/search_widget.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:flutter/material.dart';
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
          icon: Icons.filter_list,
        ),
      ],
    );
  }

  Widget buildIconButton({VoidCallback? onTap, required IconData icon}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: AppColors.black50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon, color: Colors.black),
      ),
    );
  }
}
