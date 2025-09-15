import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/data/models/product_model.dart';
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
    // إعادة تحميل المنتجات مع البحث بعد تأخير بسيط
    Future.delayed(const Duration(milliseconds: 500), () {
      _loadProducts(reset: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rising Demands"),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<ForecastingCubit, ForecastingState>(
        builder: (context, state) {
          final cubit = context.read<ForecastingCubit>();
          final products = cubit.products;

          if (state is LoadingProducts && products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (products.isEmpty) {
            return const Center(child: Text("No demands available"));
          }

          return Column(
            children: [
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
                            cubit.predictOneProduct(product.id.toString()), productId: product.id.toString(),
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
          );
        },
      ),
    );
  }

  Widget _buildPaginationControls(ProductsResponse response) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: currentPage > 1
                ? () {
                    setState(() {
                      currentPage--;
                    });
                    _loadProducts();
                  }
                : null,
          ),
          Text(
            "Page $currentPage of ${response.totalPages}",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: currentPage < response.totalPages
                ? () {
                    setState(() {
                      currentPage++;
                    });
                    _loadProducts();
                  }
                : null,
          ),
        ],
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