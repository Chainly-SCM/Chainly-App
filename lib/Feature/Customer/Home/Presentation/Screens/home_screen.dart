import 'package:chainly/Feature/Shared/widgets/order_card.dart';
import 'package:flutter/material.dart';
import 'package:chainly/config/cache/cache_const.dart';
import 'package:chainly/Core/helpers/exports.dart' hide CacheConstants;
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  List<OrderItem> _mockOrders() {
    return [
      OrderItem(
        id: 1,
        orderId: 345567,
        code: 'bd9444eb-9f49-4ec6',
        lastStatus: 'InTransit',
        companyName: 'Company’s Name',
      ),
      OrderItem(
        id: 2,
        orderId: 345568,
        code: 'bd9444eb-9f49-4ec7',
        lastStatus: 'InTransit',
        companyName: 'Company’s Name',
      ),
      OrderItem(
        id: 3,
        orderId: 345569,
        code: 'bd9444eb-9f49-4ec8',
        lastStatus: 'InTransit',
        companyName: 'Company’s Name',
      ),
    ];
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
                      Navigator.pushNamed(context, '/customer/orders');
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
                children: orders.map((order) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: OrderCard(
                      order: order,
                      // Customer opens track/details screen — no bloc here
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/customer/track',
                          arguments: order,
                        );
                      },
                      showCompany: true,
                      showCode: false,
                      showFullCode: false,
                      padding: const EdgeInsets.all(12),
                    ),
                  );
                }).toList(),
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
