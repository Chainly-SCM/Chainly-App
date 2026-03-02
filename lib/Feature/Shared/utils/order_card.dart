import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:flutter_svg/svg.dart';

class OrderCard extends StatelessWidget {
  final OrderItem order;
  final VoidCallback? onTap;
  final List<Widget>? trailingActions;
  final bool showCompany;
  final bool showFullCode;
  final bool showCode;
  final EdgeInsetsGeometry padding;
  final UserRole userRole;
  final int? index; // For stagger animation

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
    this.index,
  });

  @override
  Widget build(BuildContext context) {
    final delay = index != null
        ? AppAnimations.staggerDelay * index!
        : Duration.zero;

    return AnimatedTap(
          onTap: onTap,
          scaleDown: 0.98,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.black100, width: 1),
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
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: AppColors.black100,
                              width: 1,
                            ),
                          ),
                          child: SvgPicture.asset(
                            AppImages.productSVG,
                            width: 20,
                            height: 20,
                          ),
                        )
                        .animate(delay: delay)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1, 1),
                          duration: AppAnimations.normal,
                          curve: AppAnimations.snappyCurve,
                        ),
                    horizontalSpace(16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('#${order.orderId}', style: AppTextStyles.body2()),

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
                              style: AppTextStyles.body3(
                                color: AppColors.black400,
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
                            style: AppTextStyles.body3(
                              color: AppColors.black400,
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
                    buildStatusBadge(order.lastStatus)
                        .animate(delay: delay + 100.ms)
                        .fadeIn(duration: AppAnimations.fast)
                        .slideX(begin: 0.2, end: 0),
                    if (trailingActions != null) ...[
                      const SizedBox(width: 8),
                      ...trailingActions!,
                    ],
                  ],
                ),
              ],
            ),
          ),
        )
        .animate(delay: delay)
        .fadeIn(duration: AppAnimations.normal)
        .slideX(
          begin: -0.05,
          end: 0,
          duration: AppAnimations.normal,
          curve: AppAnimations.defaultCurve,
        );
  }
}
