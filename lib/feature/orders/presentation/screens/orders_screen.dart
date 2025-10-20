import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/feature/orders/presentation/widgets/add_order_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/orders/logic/cubit/orders_cubit.dart';
import '../widgets/order_card.dart';
import '../widgets/search_filter_row.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int currentPage = 1;
  int totalPages = 1;
  final int pageSize = 10;
  @override
  void initState() {
    super.initState();
    // Fetch orders when the screen is initialized
    // Use addPostFrameCallback to ensure context.read is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrders();
    });
  }

  void _loadOrders() {
    context.read<OrdersCubit>().getAllOrders(
      page: currentPage,
      pageSize: pageSize,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            verticalSpace(40),
            const SearchFilterRow(),
            const SizedBox(height: 20),
            Text("Orders", style: AppTextStyles.urbanist18Bold()),
            // Orders list driven by OrdersCubit
            Expanded(
              child: BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersLoading) {
                    return Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  if (state is OrdersError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is OrdersLoaded) {
                    final ordersResponse = state.ordersResponse;
                    final items = ordersResponse.items;

                    // update pagination info from response
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      setState(() {
                        totalPages = ordersResponse.totalPages > 0
                            ? ordersResponse.totalPages
                            : 1;
                        currentPage = ordersResponse.pageNumber > 0
                            ? ordersResponse.pageNumber
                            : currentPage;
                      });
                    });

                    if (items.isEmpty) {
                      return const Center(child: Text('No orders found'));
                    }

                    return ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (_, index) => OrderCard(order: items[index]),
                    );
                  }

                  // Initial / fallback
                  return const SizedBox.shrink();
                },
              ),
            ),
            // Pagination controls
            if (totalPages > 1) verticalSpace(20),
            AppPagination(
              currentPage: currentPage,
              totalPages: totalPages,
              onPageChanged: (page) {
                setState(() => currentPage = page);
                _loadOrders();
              },
            ),
            verticalSpace(50),
          ],
        ),
      ),
      floatingActionButton: const AddOrderButton(),
    );
  }
}
