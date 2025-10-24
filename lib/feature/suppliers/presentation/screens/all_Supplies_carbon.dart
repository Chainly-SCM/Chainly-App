import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/supply_item.dart';
import 'package:flutter/material.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/feature/suppliers/data/models/material_model.dart';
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
  bool _loading = true;
  String? _error;
  List<MaterialItem> _items = [];
  final int pageSize = 10;

  @override
  void initState() {
    super.initState();
    _loadPage(1);
  }

  Future<void> _loadPage(int page) async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final repo = SuppliersRepository(getIt<ApiService>());
      final resp = await repo.getMaterials(page: page, pageSize: pageSize);
      setState(() {
        currentPage = resp.pageNumber;
        totalPages = resp.totalPages;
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
            verticalSpace(20),
            BackScreenHeader(context, text: 'All Supplies'),
            verticalSpace(20),
            Card(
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
                      const Expanded(
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                      )
                    else if (_error != null)
                      Expanded(child: Center(child: Text('Error: $_error')))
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
                        onPageChanged: (p) => _loadPage(p),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
