import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/feature/orders/presentation/widgets/add_order_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/orders/logic/cubit/orders_cubit.dart';
import '../../data/models/order_reponse_model.dart';
import '../widgets/order_card.dart';
import '../widgets/search_filter_row.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch orders when the screen is initialized
    // Use addPostFrameCallback to ensure context.read is available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrdersCubit>().getAllOrders();
    });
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

            const Text(
              "Orders",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),

            const SizedBox(height: 10),

            // Orders list driven by OrdersCubit
            Expanded(
              child: BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is OrdersError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is OrdersLoaded) {
                    final ordersResponse = state.ordersResponse;
                    final items = ordersResponse.items;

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
          ],
        ),
      ),
      floatingActionButton: const AddOrderButton(),
    );
  }
}
