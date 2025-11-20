import 'package:flutter/material.dart';

class PaginationBar extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final ValueChanged<int> onPageChanged;

  const PaginationBar({
    super.key,
    required this.totalPages,
    required this.currentPage,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, size: 20),
            onPressed: currentPage > 1
                ? () => onPageChanged(currentPage - 1)
                : null,
          ),
          for (int i = 1; i <= totalPages; i++)
            InkWell(
              onTap: () => onPageChanged(i),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  "$i",
                  style: TextStyle(
                    fontWeight: i == currentPage
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: i == currentPage ? Colors.black : Colors.grey,
                  ),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.chevron_right, size: 20),
            onPressed: currentPage < totalPages
                ? () => onPageChanged(currentPage + 1)
                : null,
          ),
        ],
      ),
    );
  }
}
