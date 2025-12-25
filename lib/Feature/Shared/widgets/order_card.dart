import 'package:flutter/material.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Core/utils/enums.dart';

class OrderCard extends StatelessWidget {
  final OrderItem order;
  final VoidCallback? onTap;
  final List<Widget>? trailingActions;
  final bool showCompany;
  final bool showFullCode;
  final bool showCode;
  final EdgeInsetsGeometry padding;
  final UserRole userRole;

  const OrderCard({
    super.key,
    required this.order,
    this.onTap,
    this.trailingActions,
    this.showCompany = true,
    this.showFullCode = false,
    this.showCode = true,
    this.padding = const EdgeInsets.all(12),
    this.userRole = UserRole.manager,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Left side: icon + texts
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
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '#${order.orderId}',
                      style: AppTextStyles.urbanist16Bold(fontSize: 14),
                    ),

                    // Manager View: Code
                    if (userRole == UserRole.manager && showCode) ...[
                      const SizedBox(height: 4),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 200),
                        child: Text(
                          showFullCode
                              ? order.code
                              : (order.code.length > 15
                                    ? '${order.code.substring(0, 15)}...'
                                    : order.code),
                          style: AppTextStyles.urbanist14Regular().copyWith(
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ],

                    // Customer View: Company Name
                    if (userRole == UserRole.customer &&
                        showCompany &&
                        (order.companyName ?? '').isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        order.companyName ?? '',
                        style: AppTextStyles.urbanist14Regular().copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),

            // Right side: status badge + optional trailing actions
            Row(
              children: [
                _buildStatusBadge(order.lastStatus),
                if (trailingActions != null) ...[
                  const SizedBox(width: 8),
                  ...trailingActions!,
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    final Map<String, Color> colors = _statusToColors(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: colors['bg'],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        status,
        style: AppTextStyles.urbanist12Medium(
          color: (colors['text'] ?? Colors.black).withOpacity(0.95),
        ),
      ),
    );
  }

  Map<String, Color> _statusToColors(String status) {
    switch (status.toLowerCase()) {
      case 'delivered':
        return {'bg': Colors.green.shade100, 'text': Colors.green.shade700};
      case 'cancelled':
        return {'bg': Colors.red.shade100, 'text': Colors.red.shade700};
      case 'pending':
        return {'bg': Colors.purple.shade100, 'text': Colors.purple.shade700};
      case 'intransit':
      case 'in_transit':
        // UI color like your design (light mint background + teal text)
        return {'bg': const Color(0xFFD6EFF9), 'text': const Color(0xFF2CA5A9)};
      default:
        return {'bg': Colors.grey.shade200, 'text': Colors.black};
    }
  }
}
