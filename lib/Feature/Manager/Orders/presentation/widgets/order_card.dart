import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/order_tracking_repo.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/order_tracking_cubit.dart';
import '../../data/models/order_reponse_model.dart';
import '../screens/order_details_screen.dart';

class OrderCard extends StatelessWidget {
  final OrderItem order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => BlocProvider(
              create: (context) => OrderTrackingCubit(
                OrderTrackingRepository(getIt<ApiService>()),
              )..fetchTrackings(order.orderId),
              child: OrderDetailsScreen(order: order),
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade300, width: 1),
                  ),
                  child: Image.asset(
                    AppImages.order,
                    width: 24,
                    height: 24,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(width: 10),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#${order.orderId.toString()}',
                      style: AppTextStyles.urbanist16Bold(fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      order.code.length > 15
                          ? '${order.code.substring(0, 15)}...'
                          : order.code,
                      style: AppTextStyles.urbanist14Regular().copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            _buildStatusBadge(order.lastStatus),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "Delivered":
        bgColor = Colors.green.shade100;
        textColor = Colors.green;
        break;
      case "Cancelled":
        bgColor = Colors.red.shade100;
        textColor = Colors.red;
        break;
      case "Pending":
        bgColor = Colors.purple.shade100;
        textColor = Colors.purple;
        break;
      case "InTransit":
        bgColor = Colors.blue.shade100;
        textColor = Colors.blue;
        break;
      default:
        bgColor = Colors.grey.shade200;
        textColor = Colors.black;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: AppTextStyles.urbanist14Medium(
          color: AppColors.black.withOpacity(0.8),
        ),
      ),
    );
  }
}
