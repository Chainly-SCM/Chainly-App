import 'package:flutter/material.dart';

class PaginatedListView<T> extends StatefulWidget {
  final List<T> items;
  final int itemsPerPage;
  final Widget Function(BuildContext, T) itemBuilder;

  const PaginatedListView({
    super.key,
    required this.items,
    required this.itemsPerPage,
    required this.itemBuilder,
  });

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  int currentPage = 1;

  @override
  Widget build(BuildContext context) {
    final totalPages = (widget.items.length / widget.itemsPerPage).ceil();

    // حدد العناصر اللي هتتعرض للصفحة الحالية
    final startIndex = (currentPage - 1) * widget.itemsPerPage;
    final endIndex =
        (startIndex + widget.itemsPerPage > widget.items.length)
            ? widget.items.length
            : startIndex + widget.itemsPerPage;
    final currentItems = widget.items.sublist(startIndex, endIndex);

    return Column(
      children: [
        // ✅ القائمة
        Expanded(
          child: ListView.separated(
            itemCount: currentItems.length,
            separatorBuilder:
                (_, __) => const Divider(
                  thickness: 0.8,
                  height: 20,
                  color: Colors.grey,
                ),
            itemBuilder: (context, index) {
              return widget.itemBuilder(context, currentItems[index]);
            },
          ),
        ),

        const SizedBox(height: 10),
        PaginationWidget(
          totalPages: totalPages,
          currentPage: currentPage,
          onPageChange: (page) => setState(() => currentPage = page),
        ),
      ],
    );
  }
}

class PaginationWidget extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final ValueChanged<int> onPageChange;

  const PaginationWidget({
    super.key,
    required this.totalPages,
    required this.currentPage,
    required this.onPageChange,
  });

  List<Widget> _buildPageNumbers() {
    List<Widget> pages = [];
    if (totalPages <= 4) {
      for (int i = 1; i <= totalPages; i++) {
        pages.add(_pageButton(i));
      }
    } else {
      for (int i = 1; i <= 3; i++) {
        pages.add(_pageButton(i));
      }
      if (currentPage > 3 && currentPage < totalPages - 2) {
        pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
        pages.add(_pageButton(currentPage));
      }
      pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
      pages.add(_pageButton(totalPages));
    }
    return pages;
  }

  Widget _pageButton(int page) {
    final isSelected = currentPage == page;
    return InkWell(
      onTap: () => onPageChange(page),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          "$page",
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, size: 22),
              onPressed:
                  currentPage > 1 ? () => onPageChange(currentPage - 1) : null,
            ),
            ..._buildPageNumbers(),
            IconButton(
              icon: const Icon(Icons.chevron_right, size: 22),
              onPressed:
                  currentPage < totalPages
                      ? () => onPageChange(currentPage + 1)
                      : null,
            ),
          ],
        ),
      ),
    );
  }
}
