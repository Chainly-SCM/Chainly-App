import 'package:chainly/feature/suppliers/presentation/widgets/supplier_item.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/header_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/core/utils/search_widget.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/add_button.dart';
import 'package:chainly/feature/suppliers/logic/Suppliers_Cubit/suppliers_cubit.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';

class SuppliersScreen extends StatefulWidget {
  const SuppliersScreen({super.key});

  @override
  State<SuppliersScreen> createState() => _SuppliersScreenState();
}

class _SuppliersScreenState extends State<SuppliersScreen> {
  late final SuppliersCubit cubit;
  String? search;
  String? sortType; // 'asc' or 'desc'
  int currentPage = 1;
  final int pageSize = 10;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final repo = SuppliersRepository(getIt<ApiService>());
    cubit = SuppliersCubit(repo);
    _loadPage();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    cubit.close();
    super.dispose();
  }

  void _loadPage({int page = 1}) {
    currentPage = page;
    cubit.loadSuppliers(
      page: page,
      pageSize: pageSize,
      search: search,
      sortType: sortType,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 90),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchBarWidget(
                  searchOnText: 'Search suppliers...',
                  controller: _searchCtrl,
                  onSearchChanged: (v) {
                    search = v;
                    _loadPage(page: 1);
                  },
                ),
                const SizedBox(height: 12),
                const HeaderRow(),
                const Divider(thickness: 1, height: 24),

                Expanded(
                  child: BlocBuilder<SuppliersCubit, SuppliersState>(
                    builder: (context, state) {
                      if (state is SuppliersLoading) {
                        return const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        );
                      }

                      if (state is SuppliersError) {
                        return Center(child: Text('Error: ${state.message}'));
                      }

                      if (state is SuppliersLoaded) {
                        final resp = state.response;
                        final suppliers = resp.items;

                        if (suppliers.isEmpty) {
                          return const Center(
                            child: Text('No suppliers found'),
                          );
                        }

                        return Column(
                          children: [
                            Expanded(
                              child: ListView.separated(
                                itemCount: suppliers.length,
                                separatorBuilder: (_, __) => const Divider(
                                  thickness: 0.8,
                                  height: 28,
                                  color: Colors.grey,
                                ),
                                itemBuilder: (context, index) {
                                  final s = suppliers[index];
                                  return SupplierItem(
                                    id: s.id,
                                    name: s.name,
                                    distance: s.distance,
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 10),
                            AppPagination(
                              currentPage: resp.pageNumber,
                              totalPages: resp.totalPages,
                              onPageChanged: (p) => _loadPage(page: p),
                            ),
                          ],
                        );
                      }

                      return const SizedBox.shrink();
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: const AddSupplierButton(),
      ),
    );
  }
}
