import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Core/di/dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/order_tracking_cubit.dart';
import 'package:chainly/Core/utils/location_viewer_screen.dart';
import 'package:chainly/Core/utils/enums.dart';

import 'package:chainly/Core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/tracking_model.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/expandable_location.dart';

import 'package:chainly/Feature/Manager/Orders/presentation/widgets/info_field.dart';
import 'package:chainly/Feature/Customer/Orders/presentation/widgets/simple_tracking_item.dart';

class OrderDetailsScreen extends StatefulWidget {
  final OrderItem order;
  final UserRole userRole;

  const OrderDetailsScreen({
    super.key,
    required this.order,
    required this.userRole,
  });

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  List<TrackingEntry> trackings = [];
  bool _trackingsRequested = false;

  @override
  void initState() {
    super.initState();
    // trackings will be loaded by the cubit when the BlocProvider is created in build
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Header with optional Edit button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'Order Details',
                      style: AppTextStyles.urbanist18Bold(),
                    ),
                  ],
                ),
                if (widget.userRole == UserRole.manager)
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: Colors.black,
                      size: 20,
                    ),
                  ),
                // Placeholder to balance the header
              ],
            ),

            const SizedBox(height: 16),

            // Order Info Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        AppImages.order,
                        width: 24,
                        height: 24,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Order Information',
                        style: TextStyle(
                          color: Color(0xFF666666),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Field 1: Order ID (Manager) or Company Name (Customer)
                  if (widget.userRole == UserRole.manager)
                    InfoField(text: widget.order.orderId.toString())
                  else
                    InfoField(
                      text: widget.order.companyName ?? 'N/A',
                      image: AppImages.Facility,
                      imageColor: Colors.grey,
                    ),

                  const SizedBox(height: 12),

                  // Field 2: Public Code
                  InfoField(
                    text: widget.order.code.isNotEmpty
                        ? widget.order.code
                        : 'N/A',
                    icon: Icons.tag, // Added icon for code
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Tracking',
                style: AppTextStyles.urbanist12Medium(color: AppColors.black),
              ),
            ),
            const SizedBox(height: 16),

            // trackings handled by cubit
            Expanded(
              child: BlocProvider(
                create: (_) => getIt<OrderTrackingCubit>(),
                child: BlocBuilder<OrderTrackingCubit, OrderTrackingState>(
                  builder: (context, state) {
                    // request trackings once after first build so provider creation doesn't throw
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (!_trackingsRequested) {
                        _trackingsRequested = true;
                        context.read<OrderTrackingCubit>().fetchTrackings(
                          widget.order.orderId,
                          userRole: widget.userRole,
                        );
                      }
                    });
                    if (state is OrderTrackingLoading) {
                      return centeredCupertinoLoader();
                    }

                    if (state is OrderTrackingError) {
                      return Center(child: Text(state.message));
                    }

                    if (state is OrderTrackingLoaded) {
                      final items = state.items;
                      if (items.isEmpty) {
                        // fallback to show the order.lastStatus if no detailed trackings
                        // We construct a simple view for this case
                        return ExpandableLocation(
                          title: 'Current Status',
                          status: widget.order.lastStatus,
                          fields: [], // No details
                          onOpenMap: null,
                        );
                      }

                      return ListView(
                        children: items.map((t) {
                          // For customers: show simple tracking item
                          if (widget.userRole == UserRole.customer) {
                            return SimpleTrackingItem(
                              location: t.location.isNotEmpty
                                  ? t.location
                                  : 'User\'s Location',
                              date: t.timestamp,
                              status: t.status,
                            );
                          }

                          // For managers: show expandable location with details
                          List<Widget> fields = [
                            InfoField(text: t.timestamp, image: AppImages.date),
                            const SizedBox(height: 8),
                            InfoField(
                              text:
                                  t.updatedBy?['fullName']?.toString() ??
                                  'Unknown',
                              image: AppImages.face,
                            ),
                            const SizedBox(height: 8),
                            InfoField(
                              text: t.notes ?? 'No notes',
                              image: AppImages.notes,
                            ),
                          ];

                          return ExpandableLocation(
                            title: t.location.isNotEmpty
                                ? t.location
                                : t.timestamp,
                            status: t.status,
                            fields: fields,
                            onOpenMap:
                                (widget.userRole == UserRole.manager &&
                                    t.latitude != null &&
                                    t.longitude != null)
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => LocationViewerScreen(
                                          latitude: t.latitude!,
                                          longitude: t.longitude!,
                                          title: t.location,
                                        ),
                                      ),
                                    );
                                  }
                                : null,
                          );
                        }).toList(),
                      );
                    }

                    return const SizedBox.shrink();
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
