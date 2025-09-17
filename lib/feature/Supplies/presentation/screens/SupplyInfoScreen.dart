import 'package:chainly/feature/Supplies/logic/supplies_cubit/suppliers_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/helpers/exports.dart' hide SupplierItem;
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import '../widgets/supply_info_header.dart';
import '../widgets/suppliers_card.dart';

class SupplyInfoScreen extends StatefulWidget {
  final int materialId;
  final String name;
  final String carbon;

  const SupplyInfoScreen({
    super.key,
    required this.materialId,
    required this.name,
    required this.carbon,
  });

  @override
  State<SupplyInfoScreen> createState() => _SupplyInfoScreenState();
}

class _SupplyInfoScreenState extends State<SupplyInfoScreen> {
  late final SuppliersCubit cubit;

  @override
  void initState() {
    super.initState();
    cubit = context.read<SuppliersCubit>();
    cubit.loadSuppliers(materialId: widget.materialId);
    print('Loading suppliers for materialId: ${widget.materialId}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SupplyInfoHeader(title: widget.name),

              const SizedBox(height: 20),

              Expanded(
                child: BlocBuilder<SuppliersCubit, SuppliersState>(
                  builder: (context, state) {
                    if (state is SuppliersLoading && state.oldData.isEmpty) {
                      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
                    }
                    if (state is SuppliersLoaded) {
                      return SuppliersCard(
                        suppliers: state.data,     
                        currentPage: cubit.currentPage,
                        totalPages: cubit.totalPages,
                        onPageChanged: (page) {
                          cubit.loadSuppliers(
                            materialId: widget.materialId,
                            page: page,
                          );
                        },
                      );
                    }
                    if (state is SuppliersError) {
                      return Center(child: Text(state.message));
                    }
                    return const SizedBox();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
