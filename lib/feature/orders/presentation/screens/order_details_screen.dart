import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/feature/orders/data/models/tracking_model.dart';
import 'package:chainly/feature/orders/presentation/widgets/editable_location_widget.dart';
import 'package:chainly/feature/orders/presentation/widgets/order_info_section.dart';
import 'package:chainly/feature/suppliers/presentation/widgets/app_header.dart';
import 'package:flutter/material.dart';
import '../../data/models/order_reponse_model.dart';
import 'package:chainly/core/di/dependency_injection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logic/cubit/order_tracking_cubit.dart';
import '../../../../core/utils/location_viewer_screen.dart';

class OrderDetailsScreen extends StatefulWidget {
  final OrderItem order;
  const OrderDetailsScreen({super.key, required this.order});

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
            const SizedBox(height: 20),
            BackScreenHeader(context, text: 'Order Details'),
            const SizedBox(height: 16),
            OrderInfoSection(
              orderId: widget.order.orderId.toString(),
              publicCode: widget.order.code,
            ),

            const SizedBox(height: 24),
            Text(
              'Tracking',
              style: AppTextStyles.urbanist14Medium(color: AppColors.black),
            ),
            const SizedBox(height: 16),

            // trackings handled by cubit
            BlocProvider(
              create: (_) => getIt<OrderTrackingCubit>(),
              child: BlocBuilder<OrderTrackingCubit, OrderTrackingState>(
                builder: (context, state) {
                  // request trackings once after first build so provider creation doesn't throw
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (!_trackingsRequested) {
                      _trackingsRequested = true;
                      context.read<OrderTrackingCubit>().fetchTrackings(
                        widget.order.orderId,
                      );
                    }
                  });
                  if (state is OrderTrackingLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  if (state is OrderTrackingError) {
                    return Center(child: Text(state.message));
                  }

                  if (state is OrderTrackingLoaded) {
                    final items = state.items;
                    if (items.isEmpty) {
                      // fallback to show the order.lastStatus if no detailed trackings
                      return LocationWidget(
                        title: 'Current Status',
                        status: widget.order.lastStatus,
                        onOpenMap: null,
                      );
                    }

                    return ListView(
                      children: items.map((t) {
                        return LocationWidget(
                          title: t.location.isNotEmpty
                              ? t.location
                              : t.timestamp,
                          status: t.status,
                          date: t.timestamp,
                          name:
                              t.updatedBy?['fullName']?.toString() ?? 'Unknown',
                          notes: t.notes,
                          onOpenMap: (t.latitude != null && t.longitude != null)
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
          ],
        ),
      ),
    );
  }
}
