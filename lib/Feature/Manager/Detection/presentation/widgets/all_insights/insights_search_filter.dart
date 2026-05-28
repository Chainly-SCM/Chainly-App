import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_colors.dart';

class InsightsSearchFilter extends StatelessWidget {
  final VoidCallback onFilterTap;
  final VoidCallback onClearFilters;
  final bool hasActiveFilters;

  const InsightsSearchFilter({
    super.key,
    required this.onFilterTap,
    required this.onClearFilters,
    required this.hasActiveFilters,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                SizedBox(width: 8),
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Text("Search...", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        _buildIconButton(
          onTap: onFilterTap,
          icon: Icons.filter_list,
          hasActiveFilter: hasActiveFilters,
        ),
        if (hasActiveFilters) ...[
          const SizedBox(width: 8),
          _buildIconButton(
            onTap: onClearFilters,
            icon: Icons.clear,
            hasActiveFilter: false,
          ),
        ],
      ],
    );
  }

  Widget _buildIconButton({
    VoidCallback? onTap,
    required IconData icon,
    bool hasActiveFilter = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: hasActiveFilter
              ? AppColors.primary.withValues(alpha: 0.1)
              : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: hasActiveFilter ? AppColors.primary : Colors.black,
        ),
      ),
    );
  }
}
