import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/all_Supplies_carbon.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supply_item.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/material_model.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';

class SuppliesCarbonCard extends StatefulWidget {
  const SuppliesCarbonCard({super.key});

  @override
  State<SuppliesCarbonCard> createState() => _SuppliesCarbonCardState();
}

class _SuppliesCarbonCardState extends State<SuppliesCarbonCard> {
  List<MaterialItem> _items = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadPreview();
  }

  Future<void> _loadPreview() async {
    try {
      final repo = SuppliersRepository(getIt<ApiService>());
      final resp = await repo.getMaterials(page: 1, pageSize: 3);
      setState(() {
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
    return Card(
      color: const Color(0xffF6F6F6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset(
                  AppImages.supplies,
                  height: 20,
                  width: 20,
                  color: Colors.black38,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Supplies & Carbon Footprint ',
                        style: AppTextStyles.body3Medium(
                          color: AppColors.black600,
                        ),
                      ),
                      horizontalSpace(5),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AllSuppliesCarbon(),
                            ),
                          );
                        },
                        child: Text(
                          "See All",
                          style: AppTextStyles.fontTagline(
                            color: AppColors.black600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            if (_loading) ...[
              const SizedBox(height: 12),
              centeredCupertinoLoader(),
            ] else if (_error != null) ...[
              const SizedBox(height: 12),
              AppErrorWidget.fromError(
                error: _error!,
                compact: true,
                onRetry: () => _loadPreview(),
              ),
            ] else ...[
              const SizedBox(height: 12),

              if (_items.isEmpty)
                AppErrorWidget.notFound(
                  message: 'No materials found',
                  compact: true,
                )
              else
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: _items
                      .map(
                        (m) =>
                            buildSupplyItem(m.name, m.carbonFootprint ?? '-'),
                      )
                      .toList(),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
