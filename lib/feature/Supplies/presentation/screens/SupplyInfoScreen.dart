import 'package:bloc/bloc.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Supplies/data/models/material_model.dart';
import 'package:chainly/feature/Supplies/data/models/material_suppliers_model.dart';
import 'package:chainly/feature/Supplies/logic/suppliers_details/material_detail_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SupplyInfoScreen extends StatefulWidget {
  final int materialId;

  const SupplyInfoScreen({super.key, required this.materialId});

  @override
  State<SupplyInfoScreen> createState() => _SupplyInfoScreenState();
}

class _SupplyInfoScreenState extends State<SupplyInfoScreen> {
  int _currentPage = 1;
  final int _itemsPerPage = 6;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _sortOrder = 'asc';

  @override
  void initState() {
    super.initState();
    context.read<MaterialDetailCubit>().getMaterialById(widget.materialId);
  }

  List<Supplier> _getPaginatedSuppliers(List<Supplier> allSuppliers) {
    final filteredSuppliers = _searchQuery.isEmpty
        ? allSuppliers
        : allSuppliers.where((supplier) =>
            supplier.name.toLowerCase().contains(_searchQuery.toLowerCase())).toList();

    final startIndex = (_currentPage - 1) * _itemsPerPage;
    final endIndex = startIndex + _itemsPerPage;
    
    return filteredSuppliers.sublist(
      startIndex.clamp(0, filteredSuppliers.length),
      endIndex.clamp(0, filteredSuppliers.length),
    );
  }

  int _getTotalPages(List<Supplier> allSuppliers) {
    final filteredCount = _searchQuery.isEmpty
        ? allSuppliers.length
        : allSuppliers.where((supplier) =>
            supplier.name.toLowerCase().contains(_searchQuery.toLowerCase())).length;

    return (filteredCount / _itemsPerPage).ceil();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _currentPage = 1;
    });
  }

  void _onSortChanged() {
    setState(() {
      _sortOrder = _sortOrder == 'asc' ? 'desc' : 'asc';
    });
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: BlocBuilder<MaterialDetailCubit, MaterialDetailState>(
            builder: (context, state) {
              if (state is MaterialDetailLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is MaterialDetailError) {
                return Center(child: Text('Error: ${state.message}'));
              } else if (state is MaterialDetailLoaded) {
                final material = state.material;
                final suppliers = material.suppliers;
                final totalPages = _getTotalPages(suppliers);
                final paginatedSuppliers = _getPaginatedSuppliers(suppliers);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Back button + Title
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          material.name,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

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
                                hintText: "Search suppliers...",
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

                    // Suppliers Card
                    Card(
                      color: const Color(0xffF6F6F6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 16, 12, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header
                            Row(
                              children: [
                                Image.asset(
                                  AppImages.suppliers,
                                  width: 24,
                                  height: 24,
                                  fit: BoxFit.contain,
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  "Suppliers & Carbon Footprint",
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: _onSortChanged,
                                  child: Row(
                                    children: [
                                      const Text("Sort"),
                                      const SizedBox(width: 4),
                                      Icon(
                                        _sortOrder == 'asc' 
                                          ? Icons.arrow_upward 
                                          : Icons.arrow_downward, 
                                        size: 16, 
                                        color: Colors.grey
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Suppliers List
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: paginatedSuppliers.length,
                              itemBuilder: (context, index) {
                                final supplier = paginatedSuppliers[index];
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "${index + 1 + ((_currentPage - 1) * _itemsPerPage)}. ${supplier.name}",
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
                                              width: 20,
                                              height: 20,
                                              fit: BoxFit.contain,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              "${supplier.carbonFootprint} CO₂e",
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
                                );
                              },
                            ),

                            // Pagination
                            if (totalPages > 1) ...[
                              const SizedBox(height: 16),
                              Center(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.chevron_left, size: 20),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: _currentPage > 1
                                            ? () => _onPageChanged(_currentPage - 1)
                                            : null,
                                      ),
                                      ..._buildPageNumbers(totalPages),
                                      IconButton(
                                        icon: const Icon(Icons.chevron_right, size: 20),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: _currentPage < totalPages
                                            ? () => _onPageChanged(_currentPage + 1)
                                            : null,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              } else {
                return const Center(child: Text('Material not found'));
              }
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildPageNumbers(int totalPages) {
    List<Widget> pages = [];

    if (totalPages <= 4) {
      for (int i = 1; i <= totalPages; i++) {
        pages.add(_buildPageButton(i));
      }
    } else {
      for (int i = 1; i <= 3; i++) {
        pages.add(_buildPageButton(i));
      }

      if (_currentPage > 3 && _currentPage < totalPages - 2) {
        pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
        pages.add(_buildPageButton(_currentPage));
      }

      pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
      pages.add(_buildPageButton(totalPages));
    }

    return pages;
  }

  Widget _buildPageButton(int page) {
    bool isSelected = _currentPage == page;
    return InkWell(
      onTap: () => _onPageChanged(page),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          "$page",
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}