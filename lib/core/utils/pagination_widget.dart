import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:flutter/material.dart';

class PaginatedListView<T> extends StatefulWidget {
  final List<T> items;
  final int itemsPerPage;
  final Widget Function(BuildContext, T) itemBuilder;
  final int? totalPages; // 👈 إجمالي الصفحات من السيرفر (اختياري)
  final ValueChanged<int>? onPageChange; // 👈 للتفاعل مع Cubit عند تغيير الصفحة

  const PaginatedListView({
    Key? key,
    required this.items,
    required this.itemsPerPage,
    required this.itemBuilder,
    this.totalPages,
    this.onPageChange,
  }) : super(key: key);

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  int _currentPage = 1;

  @override
  Widget build(BuildContext context) {
    final totalPages = widget.totalPages ??
        (widget.items.length / widget.itemsPerPage).ceil();

    final startIndex = ( _currentPage - 1) * widget.itemsPerPage;
    final endIndex = (startIndex + widget.itemsPerPage > widget.items.length)
        ? widget.items.length
        : startIndex + widget.itemsPerPage;
    final currentItems = widget.items.sublist(startIndex, endIndex);

    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            itemCount: currentItems.length,
            separatorBuilder: (_, __) =>
                const Divider(thickness: 0.8, height: 20, color: Colors.grey),
            itemBuilder: (context, index) =>
                widget.itemBuilder(context, currentItems[index]),
          ),
        ),
        const SizedBox(height: 10),
        PaginationWidget(
          totalPages: totalPages,
          currentPage: _currentPage,
          onPageChange: (page) {
            setState(() => _currentPage = page);
            widget.onPageChange?.call(page); // 👈 استدعاء cubit
          },
        ),
      ],
    );
  }
}
