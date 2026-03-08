import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/supplier_item.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/header_row.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'package:chainly/Feature/Shared/utils/search_widget.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Suppliers/presentation/widgets/add_button.dart';
import 'package:chainly/Feature/Manager/Suppliers/logic/Suppliers_Cubit/suppliers_cubit.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/repos/suppliers_repo.dart';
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
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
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
                        return centeredCupertinoLoader();
                      }

                      if (state is SuppliersError) {
                        // Wrap the error view in a RefreshIndicator so the
                        // user can pull-to-refresh when an error occurs.
                        return RefreshIndicator(
                          displacement: 50,
                          backgroundColor: AppColors.primary,
                          color: AppColors.white,
                          onRefresh: () async => _loadPage(page: currentPage),
                          child: ListView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            children: [
                              SizedBox(
                                height: 300,
                                child: AppErrorWidget.fromError(
                                  error: state.message,
                                  onRetry: () => _loadPage(page: currentPage),
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      if (state is SuppliersLoaded) {
                        final resp = state.response;
                        final suppliers = resp.items;

                        if (suppliers.isEmpty) {
                          return RefreshIndicator(
                            displacement: 50,
                            backgroundColor: AppColors.primary,
                            color: AppColors.white,
                            onRefresh: () async => _loadPage(page: currentPage),
                            child: ListView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              children: [
                                SizedBox(
                                  height: 300,
                                  child: Center(
                                    child: Text(
                                      'No suppliers found',
                                      style: AppTextStyles.urbanist16Regular(
                                        color: AppColors.grey,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return Column(
                          children: [
                            Expanded(
                              child: RefreshIndicator(
                                displacement: 50,
                                backgroundColor: AppColors.primary,
                                color: AppColors.white,
                                onRefresh: () async =>
                                    _loadPage(page: currentPage),
                                child: ListView.separated(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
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
                            ),

                            const SizedBox(height: 10),
                            AppPagination(
                              currentPage: resp.pageNumber,
                              totalPages: resp.totalPages,
                              totalCount: resp.totalCount,
                              pageSize: resp.pageSize,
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
