import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/feature/orders/presentation/widgets/add_order_button.dart';
import 'package:flutter/material.dart';
import '../../data/models/order_model.dart';
import '../widgets/order_card.dart';
import '../widgets/search_filter_row.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      OrderModel(id: "#345567", status: "Delivered", date: "2025-09-20"),
      OrderModel(id: "#345568", status: "Cancelled", date: "2025-09-18"),
      OrderModel(id: "#345569", status: "Pending", date: "2025-09-15"),
      OrderModel(id: "#345570", status: "Delivered", date: "2025-09-14"),
      OrderModel(id: "#345571", status: "InTransit", date: "2025-09-12"),
    ];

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

            Expanded(
              child: ListView.separated(
                itemCount: orders.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, index) => OrderCard(order: orders[index]),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const AddOrderButton(),
    );
  }
}
