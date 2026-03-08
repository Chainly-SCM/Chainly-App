import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/utils/search_widget.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supply_item.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:chainly/Feature/Manager/Suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/material_model.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';

class AllSuppliesCarbon extends StatefulWidget {
  const AllSuppliesCarbon({super.key});

  @override
  State<AllSuppliesCarbon> createState() => _AllSuppliesCarbonState();
}

class _AllSuppliesCarbonState extends State<AllSuppliesCarbon> {
  int currentPage = 1;
  int totalPages = 1;
  int totalCount = 0;
  bool _loading = true;
  String? _error;
  List<MaterialItem> _items = [];
  final int pageSize = 10;
  String? _currentSearch;
  Timer? _searchDebounce;

  @override
  void initState() {
    super.initState();
    _loadPage(1);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> _loadPage(int page, {String? search}) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repo = SuppliersRepository(getIt<ApiService>());
      // If caller provided a search term use it, otherwise use the last one
      final effectiveSearch = (search == null || search.isEmpty)
          ? _currentSearch
          : search;
      final resp = await repo.getMaterials(
        page: page,
        pageSize: pageSize,
        search: effectiveSearch,
      );
      setState(() {
        currentPage = resp.pageNumber;
        totalPages = resp.totalPages;
        totalCount = resp.totalCount;
        _items = resp.items;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(30),
            SearchBarWidget(
              searchOnText: 'Search Supplies',
              onSearchChanged: (value) {
                // Debounce user input to avoid firing API on every keystroke
                _searchDebounce?.cancel();
                _searchDebounce = Timer(const Duration(milliseconds: 400), () {
                  final trimmed = value.trim();
                  final q = trimmed.isEmpty ? null : trimmed;
                  // store search and reload first page
                  _currentSearch = q;
                  _loadPage(1, search: q);
                });
              },
            ),
            verticalSpace(15),
            // Give the Card bounded height so internal Expanded widgets (like the
            // loading indicator or the ListView) can size correctly.
            Text(
              'All Supplies',
              style: AppTextStyles.urbanist20Bold(color: Colors.black),
            ),
            verticalSpace(15),

            Expanded(
              child: Card(
                color: const Color(0xffF6F6F6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Supplies & Carbon Footprint ',
                        style: AppTextStyles.urbanist16Regular(
                          color: Colors.black54,
                        ),
                      ),

                      if (_loading)
                        Expanded(child: centeredCupertinoLoader())
                      else if (_error != null)
                        Expanded(
                          child: AppErrorWidget.fromError(
                            error: _error!,
                            onRetry: () => _loadPage(currentPage),
                          ),
                        )
                      else ...[
                        Expanded(
                          child: ListView.separated(
                            itemCount: _items.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final m = _items[index];
                              return buildSupplyItem(
                                m.name,
                                m.carbonFootprint ?? '-',
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppPagination(
                          currentPage: currentPage,
                          totalPages: totalPages,
                          totalCount: totalCount,
                          pageSize: pageSize,
                          onPageChanged: (p) => _loadPage(p),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
