import 'dart:async';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/core/utils/search_widget.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/Feature/Manager/Home/presentation/widgets/demand_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllRisingDemandsScreen extends StatefulWidget {
  const AllRisingDemandsScreen({super.key});

  @override
  State<AllRisingDemandsScreen> createState() => _AllRisingDemandsScreenState();
}

class _AllRisingDemandsScreenState extends State<AllRisingDemandsScreen> {
  int currentPage = 1;
  int totalPages = 1;
  int totalCount = 0;
  final int pageSize = 10;
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts({bool reset = false}) {
    if (reset) {
      currentPage = 1;
    }
    context.read<ForecastingCubit>().getAllProducts(
      pageNumber: currentPage,
      pageSize: pageSize,
      search: _searchController.text,
    );
  }

  void _onSearchChanged(String value) {
    // Debounce user typing
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _loadProducts(reset: true);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ForecastingCubit, ForecastingState>(
        builder: (context, state) {
          final cubit = context.read<ForecastingCubit>();
          final products = cubit.products;

          if (state is PaginatedProductsLoaded) {
            final newTotal = state.productsResponse.totalPages > 0
                ? state.productsResponse.totalPages
                : 1;
            final newPage = state.productsResponse.pageNumber > 0
                ? state.productsResponse.pageNumber
                : currentPage;
            final newCount = state.productsResponse.totalCount;

            if (newTotal != totalPages ||
                newPage != currentPage ||
                newCount != totalCount) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  setState(() {
                    totalPages = newTotal;
                    currentPage = newPage;
                    totalCount = newCount;
                  });
                }
              });
            }
          }

          final displayTotalPages = state is PaginatedProductsLoaded
              ? state.productsResponse.totalPages
              : totalPages;

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                verticalSpace(40),
                BackScreenHeader(context, text: "All Rising Demands"),
                verticalSpace(15),
                SearchBarWidget(
                  searchOnText: "Search products...",
                  onSearchChanged: _onSearchChanged,
                  controller: _searchController,
                ),
                verticalSpace(2),

                // Products List
                Expanded(
                  child: Builder(
                    builder: (_) {
                      if (state is LoadingProducts) {
                        return Center(
                          child: CupertinoActivityIndicator(
                            color: AppColors.primary,
                          ),
                        );
                      }

                      if (products.isEmpty) {
                        return const Center(
                          child: Text(
                            "No products found",
                            style: TextStyle(fontSize: 16),
                          ),
                        );
                      }

                      return ListView.builder(
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return DemandItem(
                            title: product.name,
                            stock: "In-Stock: ${product.stock}",
                            onTap: () =>
                                cubit.predictOneProduct(product.id.toString()),
                            productId: product.id.toString(),
                          );
                        },
                      );
                    },
                  ),
                ),

                if (displayTotalPages > 1) verticalSpace(20),
                if (displayTotalPages > 1)
                  AppPagination(
                    currentPage: currentPage,
                    totalPages: displayTotalPages,
                    totalCount: totalCount,
                    pageSize: pageSize,
                    onPageChanged: (page) {
                      setState(() => currentPage = page);
                      _loadProducts();
                    },
                  ),
                verticalSpace(20),
              ],
            ),
          );
        },
      ),
    );
  }
}
