import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:flutter_svg/svg.dart';

class AppPagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;
  final int? totalCount;
  final int? pageSize;

  const AppPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    this.totalCount,
    this.pageSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Pagination controls
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.black100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Left arrow
                _buildArrowButton(
                  iconPath: AppImages.leftSVG,
                  enabled: currentPage > 1,
                  onTap: () => onPageChanged(currentPage - 1),
                ),

                horizontalSpace(12),

                // Page numbers
                ..._buildPageNumbers(),

                horizontalSpace(12),

                // Right arrow
                _buildArrowButton(
                  iconPath: AppImages.rightSVG,
                  enabled: currentPage < totalPages,
                  onTap: () => onPageChanged(currentPage + 1),
                ),
              ],
            ),
          ),
        ),

        // Results count text
        if (totalCount != null && pageSize != null) ...[
          verticalSpace(12),
          _buildResultsText(),
        ],
      ],
    );
  }

  // Arrow button builder
  Widget _buildArrowButton({
    required String iconPath,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: SvgPicture.asset(
        iconPath,
        width: 20,
        height: 20,
        color: enabled ? AppColors.black : AppColors.black300,
      ),
    );
  }

  // Page numbers logic
  List<Widget> _buildPageNumbers() {
    List<Widget> pages = [];

    if (totalPages <= 4) {
      // Show all pages if 4 or fewer
      for (int i = 1; i <= totalPages; i++) {
        pages.add(_buildPageButton(i));
        if (i < totalPages) pages.add(horizontalSpace(8));
      }
      return pages;
    }

    // Always show first page
    pages.add(_buildPageButton(1));
    pages.add(horizontalSpace(8));

    if (currentPage > 3) {
      pages.add(_buildEllipsis());
      pages.add(horizontalSpace(8));
    }

    // Show pages around current page
    int startPage = (currentPage - 1).clamp(2, totalPages - 1);
    int endPage = (currentPage + 1).clamp(2, totalPages - 1);

    // Adjust to show 2 if we're near the beginning
    if (currentPage <= 3) {
      startPage = 2;
      endPage = 2.clamp(2, totalPages - 1);
    }

    // Adjust to show second-to-last if we're near the end
    if (currentPage >= totalPages - 2) {
      startPage = (totalPages - 1).clamp(2, totalPages - 1);
      endPage = (totalPages - 1).clamp(2, totalPages - 1);
    }

    for (int i = startPage; i <= endPage; i++) {
      if (i == currentPage ||
          (currentPage <= 2 && i == 2) ||
          (currentPage >= totalPages - 1 && i == totalPages - 1)) {
        pages.add(_buildPageButton(i));
        if (i < endPage) pages.add(horizontalSpace(8));
      }
    }

    if (currentPage < totalPages - 2) {
      pages.add(horizontalSpace(8));
      pages.add(_buildEllipsis());
    }

    pages.add(horizontalSpace(8));
    // Always show last page
    pages.add(_buildPageButton(totalPages));

    return pages;
  }

  // Page button
  Widget _buildPageButton(int page) {
    final isActive = page == currentPage;
    return GestureDetector(
      onTap: () => onPageChanged(page),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive
              ? AppColors.primary.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          page.toString(),
          style: AppTextStyles.body2(
            color: isActive ? AppColors.primary : AppColors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return Text("...", style: AppTextStyles.body2(color: AppColors.black400));
  }

  Widget _buildResultsText() {
    if (totalCount == null || pageSize == null) return const SizedBox.shrink();

    final startResult = ((currentPage - 1) * pageSize!) + 1;
    final endResult = (currentPage * pageSize!).clamp(0, totalCount!);

    return Text(
      'showing $startResult :: $endResult results out of $totalCount',
      style: AppTextStyles.body3(color: AppColors.black400),
    );
  }
}
