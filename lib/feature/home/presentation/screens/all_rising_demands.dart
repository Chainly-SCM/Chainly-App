import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_cubit.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/feature/home/presentation/widgets/demand_item.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllRisingDemandsScreen extends StatefulWidget {
  const AllRisingDemandsScreen({super.key});

  @override
  State<AllRisingDemandsScreen> createState() => _AllRisingDemandsScreenState();
}

class _AllRisingDemandsScreenState extends State<AllRisingDemandsScreen> {
  final ScrollController _scrollController = ScrollController();
  int currentPage = 1;

  @override
void initState() {
  super.initState();
  _loadProducts();
  _scrollController.addListener(_onScroll);
}

void _loadProducts() {
  context.read<ForecastingCubit>().getAllProducts(
    pageNumber: currentPage,
    pageSize: 10,
  );
}

void _onScroll() {
  if (_scrollController.position.pixels ==
      _scrollController.position.maxScrollExtent) {
    final cubit = context.read<ForecastingCubit>();
    final state = cubit.state;
    if (state is PaginatedProductsLoaded &&
        currentPage < state.productsResponse.totalPages) {
      currentPage++;
      _loadProducts();
    }
  }
}

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(title: const Text("Rising Demands")),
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

        return ListView.builder(
          controller: _scrollController,
          itemCount: products.length + 1,
          itemBuilder: (context, index) {
            if (index < products.length) {
              final product = products[index];
              return DemandItem(
                title: product.name,
                stock: "In-Stock: ${product.stock}",
                message: "Tap to load prediction...",
                onTap: () =>
                    cubit.predictOneProduct(product.id.toString()),
              );
            } else if (state is PaginatedProductsLoaded &&
                currentPage < state.productsResponse.totalPages) {
              return const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return const SizedBox.shrink();
          },
        );
      },
    ),
  );
}

    
  Widget _buildLoadingIndicator(PaginatedProductsLoaded state) {
    if (currentPage < state.productsResponse.totalPages) {
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    return const SizedBox.shrink();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
