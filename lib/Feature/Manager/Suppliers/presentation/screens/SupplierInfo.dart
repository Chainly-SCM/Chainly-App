import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Shared/Auth/auth_imports.dart';
import 'package:chainly/Feature/Shared/utils/location_viewer_screen.dart';
import 'package:chainly/Feature/Manager/Suppliers/logic/Suppliers_details_Cubit/supplier_detail_cubit.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/screens/all_Supplies_carbon.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supplier_info.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supplies_carbon_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';

class SupplierInfoScreen extends StatefulWidget {
  final int supplierId;

  const SupplierInfoScreen({super.key, required this.supplierId});

  @override
  State<SupplierInfoScreen> createState() => _SupplierInfoScreenState();
}

class _SupplierInfoScreenState extends State<SupplierInfoScreen> {
  late final SupplierDetailCubit cubit;

  @override
  void initState() {
    super.initState();
    final repo = SuppliersRepository(getIt<ApiService>());
    cubit = SupplierDetailCubit(repo);
    cubit.loadSupplierDetail(widget.supplierId);
  }

  @override
  void dispose() {
    cubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BackScreenHeader(context, text: 'Supplier Information'),
                verticalSpace(20),
                Row(
                  children: [
                    buildOutlinedButtonWithImage(
                      AppImages.Facility,
                      "Weaving & dyeing plant",
                    ),
                    horizontalSpace(10),
                    buildOutlinedButtonWithImage(AppImages.sector, "Textiles"),
                  ],
                ),

                const SizedBox(height: 20),
                BlocBuilder<SupplierDetailCubit, SupplierDetailState>(
                  builder: (context, state) {
                    if (state is SupplierDetailLoading) {
                      return Center(
                        child: CupertinoActivityIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    }

                    if (state is SupplierDetailError) {
                      return AppErrorWidget.fromError(
                        error: state.message,
                        onRetry: () => context
                            .read<SupplierDetailCubit>()
                            .loadSupplierDetail(widget.supplierId),
                      );
                    }

                    if (state is SupplierDetailLoaded) {
                      final s = state.supplier;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SupplierInfoWidget(detail: s),
                          const SizedBox(height: 20),
                          SuppliesCarbonCard(),
                        ],
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildOutlinedButtonWithImage(String imagePath, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.turquoise100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Image.asset(imagePath, height: 14, width: 14),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.body3Medium(
              color: AppColors.turquoise500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
