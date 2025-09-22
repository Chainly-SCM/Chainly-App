import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/core/utils/custom_text_field.dart';
import 'package:chainly/core/utils/numbered_pagination.dart';
import 'package:chainly/core/utils/search_widget.dart';
import 'package:chainly/feature/home/data/models/prediction/product_model.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/feature/home/presentation/widgets/demand_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllRisingDemandsScreen extends StatefulWidget {
  const AllRisingDemandsScreen({super.key});

  @override
  State<AllRisingDemandsScreen> createState() => _AllRisingDemandsScreenState();
}

class _AllRisingDemandsScreenState extends State<AllRisingDemandsScreen> {
  final ScrollController _scrollController = ScrollController();
  int currentPage = 1;
  bool _isLoadingMore = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadProducts();
    _scrollController.addListener(_onScroll);
  }

  void _loadProducts({bool reset = false}) {
    if (reset) {
      currentPage = 1;
    }

    context.read<ForecastingCubit>().getAllProducts(
      pageNumber: currentPage,
      pageSize: 10,
      search: _searchController.text,
    );
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      final cubit = context.read<ForecastingCubit>();
      final state = cubit.state;

      if (state is PaginatedProductsLoaded &&
          currentPage < state.productsResponse.totalPages &&
          !_isLoadingMore) {
        setState(() {
          _isLoadingMore = true;
          currentPage++;
        });
        _loadProducts();
        setState(() => _isLoadingMore = false);
      }
    }
  }

  void _onSearchChanged(String value) {
    Future.delayed(const Duration(milliseconds: 500), () {
      _loadProducts(reset: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ForecastingCubit, ForecastingState>(
        builder: (context, state) {
          final cubit = context.read<ForecastingCubit>();
          final products = cubit.products;

          if (state is LoadingProducts && products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (products.isEmpty) {
            return const Center(child: Text("No Products available"));
          }

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                verticalSpace(40),
                BackScreenHeader(text: "Rising Demands"),
                verticalSpace(15),
                SearchBarWidget(
                  SearchOnText: "Search products...",
                  onSearchChanged: _onSearchChanged,
                ),
                verticalSpace(2),

                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: products.length + 1,
                    itemBuilder: (context, index) {
                      if (index < products.length) {
                        final product = products[index];
                        return DemandItem(
                          title: product.name,
                          stock: "In-Stock: ${product.stock}",
                          onTap: () =>
                              cubit.predictOneProduct(product.id.toString()),
                          productId: product.id.toString(),
                        );
                      } else if (_isLoadingMore) {
                        return const Padding(
                          padding: EdgeInsets.all(16.0),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  ),
                ),

                // Pagination Controls
                if (state is PaginatedProductsLoaded)
                  _buildPaginationControls(state.productsResponse),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPaginationControls(ProductsResponse response) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: NumberedPagination(
        currentPage: currentPage,
        totalPages: response.totalPages,
        onPageChanged: (page) {
          setState(() => currentPage = page);
          _loadProducts();
        },
        // Optional custom styling:
        maxVisiblePages: 3,
        activeColor: AppColors.primary,
        inactiveColor: Colors.grey,
        borderColor: Colors.grey.shade300,
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }
}
