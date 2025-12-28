import 'package:chainly/Feature/Shared/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Core/utils/enums.dart';
import 'package:chainly/Feature/Shared/Orders/presentation/screens/order_details_screen.dart';
import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/Core/helpers/exports.dart' hide CacheConstants;
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<OrdersCubit>().getAllOrders(
      userRole: UserRole.customer,
      status: 'InTransit',
    );
  }

  // messages chatbot مؤقته
  List<String> _mockChats() {
    return [
      'Quia inventore qui autem debitis dolor suscipit quae.',
      'Soluta cum nihil incidunt operiam.',
    ];
  }

  @override
  Widget build(BuildContext context) {
    final userName = CacheHelper.getString(key: CacheConstants.userName);
    final orders = _mockOrders();
    final chats = _mockChats();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: ListView(
            children: [
              const SizedBox(height: 16),

              const SizedBox(height: 12),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      userName != null
                          ? 'Welcome back, $userName'
                          : 'Welcome back!',
                      style: AppTextStyles.Title,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Your active orders',
                    style: AppTextStyles.urbanist16SemiBold(),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.customerOrders);
                    },
                    child: Text(
                      'see all',
                      style: AppTextStyles.urbanist14Regular().copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              BlocBuilder<OrdersCubit, OrdersState>(
                builder: (context, state) {
                  if (state is OrdersLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is OrdersError) {
                    return Center(child: Text(state.message));
                  } else if (state is OrdersLoaded) {
                    final orders = state.ordersResponse.items
                        .where(
                          (order) =>
                              order.lastStatus.toLowerCase() == '2',
                        )
                        .toList();
                    if (orders.isEmpty) {
                      return const Center(child: Text('No active orders'));
                    }
                    return Column(
                      children: orders.map((order) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: OrderCard(
                            order: order,
                            // Customer opens track/details screen — no bloc here
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => OrderDetailsScreen(
                                    order: order,
                                    userRole: UserRole.customer,
                                  ),
                                ),
                              );
                            },
                            showCompany: true,
                            showCode: false,
                            showFullCode: false,
                            padding: const EdgeInsets.all(12),
                          ),
                        );
                      }).toList(),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              const SizedBox(height: 20),

              // Recent chats header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent chats',
                    style: AppTextStyles.urbanist16SemiBold(),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/customer/chats');
                    },
                    child: Text(
                      'see all',
                      style: AppTextStyles.urbanist14Regular().copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Column(
                children: chats.map((text) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDAF1EE),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: Image(
                              image: AssetImage(AppImages.ai),
                              width: 20,
                              height: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              text,
                              style: AppTextStyles.urbanist14Regular(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 120),
            ],
          ),
        ),
      ),
    );
  }
}
