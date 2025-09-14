import 'package:flutter/material.dart';
import '../../data/models/order_model.dart';
import '../widgets/order_card.dart';
import '../widgets/search_filter_row.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = [
      OrderModel(
        id: "#345567",
        date: "04 Sep. 2025",
        status: "Delivered",
        amount: "£1234",
      ),
      OrderModel(
        id: "#345568",
        date: "04 Sep. 2025",
        status: "Cancelled",
        amount: "£1778",
      ),
      OrderModel(
        id: "#345569",
        date: "04 Sep. 2025",
        status: "Processing",
        amount: "£889",
      ),
      OrderModel(
        id: "#345570",
        date: "04 Sep. 2025",
        status: "Delivered",
        amount: "£1234",
      ),
      OrderModel(
        id: "#345571",
        date: "04 Sep. 2025",
        status: "Processing",
        amount: "£889",
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SearchFilterRow(),
            const SizedBox(height: 20),

            const Text(
              "Orders Tracking",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),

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
    );
  }
}
