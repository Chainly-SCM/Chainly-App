import 'package:chainly/core/Theme/app_colors.dart';
import 'package:flutter/material.dart';

class NumberedPagination extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;
  final int maxVisiblePages;
  final Color activeColor;
  final Color inactiveColor;
  final Color borderColor;

  const NumberedPagination({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    this.maxVisiblePages = 3,
    this.activeColor = AppColors.primary,
    this.inactiveColor = Colors.black,
    this.borderColor = const Color(0xFFDDDDDD),
  }) : super(key: key);

  List<Widget> _buildPageNumbers() {
    List<Widget> pages = [];

    // Calculate sliding window
    int startPage = currentPage - (maxVisiblePages ~/ 2);
    if (startPage < 1) startPage = 1;

    int endPage = startPage + maxVisiblePages - 1;
    if (endPage > totalPages) {
      endPage = totalPages;
      startPage = (endPage - maxVisiblePages + 1).clamp(1, totalPages);
    }

    // Left ellipsis if needed
    if (startPage > 1) {
      pages.add(_pageButton(1));
      if (startPage > 2) pages.add(const Text('...'));
    }

    // Page window
    for (int i = startPage; i <= endPage; i++) {
      pages.add(_pageButton(i));
    }

    // Right ellipsis if needed
    if (endPage < totalPages) {
      if (endPage < totalPages - 1) pages.add(const Text('...'));
      pages.add(_pageButton(totalPages));
    }

    return pages;
  }

  Widget _pageButton(int i) {
    final bool isActive = i == currentPage;
    return GestureDetector(
      onTap: () => onPageChanged(i),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? activeColor : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          '$i',
          style: TextStyle(
            color: isActive ? Colors.white : inactiveColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: currentPage > 1
                ? () => onPageChanged(currentPage - 1)
                : null,
          ),
          ..._buildPageNumbers(),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: currentPage < totalPages
                ? () => onPageChanged(currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }
}
