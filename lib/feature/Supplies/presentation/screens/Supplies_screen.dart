import 'package:bloc/bloc.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Supplies/data/models/material_model.dart';
import 'package:chainly/feature/Supplies/logic/materials_cubit/materials_cubit.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/pagination_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SuppliesScreen extends StatefulWidget {
  const SuppliesScreen({super.key});

  @override
  State<SuppliesScreen> createState() => _SuppliesScreenState();
}

class _SuppliesScreenState extends State<SuppliesScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _currentPage = 1;
  final int _itemsPerPage = 10;
  String _searchQuery = '';
  String _sortOrder = 'asc';

  @override
  void initState() {
    super.initState();
    _loadMaterials();
  }

  void _loadMaterials() {
    context.read<MaterialsCubit>().getAllMaterials(
          pageNumber: _currentPage,
          pageSize: _itemsPerPage,
          search: _searchQuery,
          sortOrder: _sortOrder,
        );
  }

  void _onSearchChanged(String query) {
    _searchQuery = query;
    _currentPage = 1;
    _loadMaterials();
  }

  void _onSortChanged() {
    _sortOrder = _sortOrder == 'asc' ? 'desc' : 'asc';
    _loadMaterials();
  }

  void _onPageChanged(int page) {
    _currentPage = page;
    _loadMaterials();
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
              // Search Bar
              Container(
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.grey, size: 20),
                    const SizedBox(width: 6),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: "Search materials...",
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                        ),
                        onChanged: _onSearchChanged,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // Title
              Text(
                "Supplies",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 30),
              
              // Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Supply",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                      color: Colors.black38,
                    ),
                  ),
                  GestureDetector(
                    onTap: _onSortChanged,
                    child: Row(
                      children: [
                        const Text(
                          "Carbon Footprint",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                            color: Colors.black38,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          _sortOrder == 'asc' 
                            ? Icons.arrow_upward 
                            : Icons.arrow_downward, 
                          size: 16, 
                          color: Colors.black38
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(thickness: 1, height: 20),

              // Materials List
              Expanded(
                child: BlocBuilder<MaterialsCubit, MaterialsState>(
                  builder: (context, state) {
                    if (state is MaterialsLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is MaterialsError) {
                      return Center(child: Text('Error: ${state.message}'));
                    } else if (state is MaterialsLoaded) {
                      final materials = state.materials.data;
                      final totalPages = (state.materials.totalCount / _itemsPerPage).ceil();

                      return Column(
                        children: [
                          Expanded(
                            child: ListView.separated(
                              itemCount: materials.length,
                              separatorBuilder: (_, __) => const Divider(
                                thickness: 0.8,
                                height: 20,
                                color: Colors.grey,
                              ),
                              itemBuilder: (context, index) {
                                final material = materials[index];
                                return InkWell(
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      Routes.supplyInfoScreen,
                                      arguments: material.id,
                                    );
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 8),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          material.name,
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.teal.shade50,
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                          child: Row(
                                            children: [
                                              Image.asset(
                                                AppImages.eco,
                                                height: 14,
                                                width: 14,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                "${material.carbonFootprint} CO₂e",
                                                style: const TextStyle(
                                                  color: Colors.teal,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(height: 10),
                          
                          // Pagination
                          if (totalPages > 1)
                            PaginationWidget(
                              totalPages: totalPages,
                              currentPage: _currentPage,
                              onPageChange: _onPageChanged,
                            ),
                        ],
                      );
                    } else {
                      return const Center(child: Text('No materials found'));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

extension on MaterialResponseModel {
   get data => null;
}