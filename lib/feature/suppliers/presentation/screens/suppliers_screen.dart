import 'package:chainly/core/utils/search_widget.dart';
import 'package:chainly/feature/suppliers/presentation/screens/SupplierInfo.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/add_button.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:chainly/feature/suppliers/logic/cubit/suppliers_cubit.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/di/dependency_injection.dart';

class SuppliersScreen extends StatefulWidget {
  SuppliersScreen({super.key});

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
    // create repository + cubit using the existing ApiService from GetIt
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
                    // simple behavior: reload from first page on search changes
                    _loadPage(page: 1);
                  },
                ),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const TitleWidget(),
                    Row(
                      children: [
                        const Text('Sort:'),
                        const SizedBox(width: 8),
                        DropdownButton<String>(
                          value: sortType,
                          hint: const Text('Distance'),
                          items: const [
                            DropdownMenuItem(value: 'asc', child: Text('Asc')),
                            DropdownMenuItem(
                              value: 'desc',
                              child: Text('Desc'),
                            ),
                          ],
                          onChanged: (v) {
                            setState(() => sortType = v);
                            _loadPage(page: 1);
                          },
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const HeaderRow(),
                const Divider(thickness: 1, height: 24),

                Expanded(
                  child: BlocBuilder<SuppliersCubit, SuppliersState>(
                    builder: (context, state) {
                      if (state is SuppliersLoading) {
                        return const Center(child: CircularProgressIndicator());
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
                                    name: s.name,
                                    distance: s.distance,
                                  );
                                },
                              ),
                            ),

                            const SizedBox(height: 10),
                            PaginationWidget(
                              totalPages: resp.totalPages,
                              currentPage: resp.pageNumber,
                              onPageChange: (p) => _loadPage(page: p),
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

class TitleWidget extends StatelessWidget {
  const TitleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Suppliers",
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade800,
      ),
    );
  }
}

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supplier",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Colors.black38,
          ),
        ),
        Row(
          children: [
            Text(
              "Distance",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: Colors.black38,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.swap_vert, size: 18, color: Colors.black38),
          ],
        ),
      ],
    );
  }
}

class SupplierList extends StatelessWidget {
  final List<Map<String, dynamic>> suppliers;
  final String Function(dynamic) formatDistance;

  const SupplierList({
    super.key,
    required this.suppliers,
    required this.formatDistance,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: suppliers.length,
      separatorBuilder: (_, __) =>
          const Divider(thickness: 0.8, height: 28, color: Colors.grey),
      itemBuilder: (context, index) {
        final item = suppliers[index];
        return SupplierItem(
          name: item['name'],
          distance: formatDistance(item['distance']),
        );
      },
    );
  }
}

class SupplierItem extends StatelessWidget {
  final String name;
  final String distance;

  const SupplierItem({super.key, required this.name, required this.distance});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SupplierInfoScreen()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(fontSize: 15)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: Colors.teal),
                  const SizedBox(width: 5),
                  Text(
                    distance,
                    style: const TextStyle(color: Colors.teal, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
