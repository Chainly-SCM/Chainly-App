import 'package:chainly/Feature/Shared/utils/order_card.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:chainly/Feature/Shared/Orders/presentation/screens/order_details_screen.dart';
import 'package:flutter_svg/svg.dart';

class CustomerHomeScreen extends StatefulWidget {
  const CustomerHomeScreen({super.key});

  @override
  State<CustomerHomeScreen> createState() => _CustomerHomeScreenState();
}

class _CustomerHomeScreenState extends State<CustomerHomeScreen> {
  String? userName;

  @override
  void initState() {
    super.initState();
    context.read<OrdersCubit>().getAllOrders(
      userRole: UserRole.customer,
      status: 'InTransit',
    );
  }

  Future<void> fetchUserName() async {
    final name = CacheHelper.getString(key: CacheConstants.userName);
    setState(() {
      userName = name;
    });
  }

  List<String> _mockChats() {
    return [
      'Quia inventore qui autem debitis dolor suscipit quae.',
      'Soluta cum nihil incidunt operiam.',
    ];
  }

  _loadHomeData() {
    context.read<OrdersCubit>().getAllOrders(
      userRole: UserRole.customer,
      status: 'InTransit',
    );
  }

  @override
  Widget build(BuildContext context) {
    final chats = _mockChats();

    return RefreshIndicator(
      displacement: 50,
      backgroundColor: AppColors.primary,

      color: AppColors.white,
      onRefresh: () async {
        _loadHomeData();
      },

      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: ListView(
              children: [
                verticalSpace(16),
                Row(
                      children: [
                        Text('Welcome back, ', style: AppTextStyles.fontH1()),
                        Text(userName ?? '', style: AppTextStyles.fontH1()),
                        SvgPicture.asset(
                          "assets/icons/Shared/bye.svg",
                          width: 24,
                          height: 24,
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(duration: AppAnimations.normal)
                    .slideX(
                      begin: -0.1,
                      end: 0,
                      duration: AppAnimations.normal,
                      curve: AppAnimations.defaultCurve,
                    ),
                verticalSpace(24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Your active orders', style: AppTextStyles.body1()),
                    AnimatedTap(
                      onTap: () {
                        Navigator.pushNamed(context, Routes.customerOrders);
                      },
                      child: Text(
                        'see all',
                        style: AppTextStyles.body3(color: AppColors.black700),
                      ),
                    ),
                  ],
                ).animate(delay: 100.ms).fadeIn(duration: AppAnimations.normal),
                verticalSpace(16),

                BlocBuilder<OrdersCubit, OrdersState>(
                  builder: (context, state) {
                    if (state is OrdersLoading) {
                      return centeredCupertinoLoader();
                    } else if (state is OrdersError) {
                      return AppErrorWidget.fromError(
                        error: state.message,
                        compact: true,
                        onRetry: () => _loadHomeData(),
                      );
                    } else if (state is OrdersLoaded) {
                      final orders = state.ordersResponse.items
                          .where(
                            (order) =>
                                order.lastStatus.toLowerCase() == 'intransit',
                          )
                          .toList();
                      if (orders.isEmpty) {
                        return Center(
                          child: Text(
                            'No active orders',
                            style: AppTextStyles.body1(),
                          ),
                        );
                      }
                      return Column(
                        children: orders.map((order) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: OrderCard(
                              order: order,
                              userRole: UserRole.customer,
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

                verticalSpace(20),

                // Recent chats header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Recent chats', style: AppTextStyles.body1()),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/customer/chats');
                      },
                      child: Text(
                        'see all',
                        style: AppTextStyles.body3(color: AppColors.black700),
                      ),
                    ),
                  ],
                ),

                verticalSpace(16),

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
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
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
                            horizontalSpace(12),
                            Expanded(
                              child: Text(
                                text,
                                style: AppTextStyles.body3(
                                  color: AppColors.black600,
                                ),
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
      ),
    );
  }
}
