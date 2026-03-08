import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/helpers/exports.dart' hide AppColors;
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:flutter/material.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/core/di/dependency_injection.dart' hide getIt;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/order_tracking_cubit.dart';
import 'package:chainly/Feature/Shared/utils/location_viewer_screen.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';

import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/tracking_model.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/expandable_location.dart';

import 'package:chainly/Feature/Shared/utils/info_field.dart';
import 'package:chainly/Feature/Customer/Orders/presentation/widgets/simple_tracking_item.dart';
import 'package:flutter_svg/svg.dart';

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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              BackScreenHeader(context, text: 'Order Details'),

              verticalSpace(20),

              // Order Info Section
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.black50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AppImages.productSVG),
                        horizontalSpace(10),
                        Text(
                          'Order Information',
                          style: AppTextStyles.body3(color: AppColors.black800),
                        ),
                      ],
                    ),
                    verticalSpace(10),
                    // Field 1: Order ID (Manager) or Company Name (Customer)
                    if (widget.userRole == UserRole.manager)
                      InfoField(text: widget.order.orderId.toString())
                    else
                      InfoField(
                        text: widget.order.companyName ?? 'N/A',
                        image: AppImages.Facility,
                        imageColor: Colors.grey,
                      ),

                    verticalSpace(2),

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
              verticalSpace(24),
              //<<<<<<<<<<<<<<<<<<<<<<<<< Tracking section >>>>>>>>>>>>>>>>>>>>>>>>>>
              Text(
                'Tracking',
                style: AppTextStyles.body1(color: AppColors.black900),
              ),
              verticalSpace(15),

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
                        return AppErrorWidget.fromError(
                          error: state.message,
                          compact: true,
                          onRetry: () =>
                              context.read<OrderTrackingCubit>().fetchTrackings(
                                widget.order.orderId,
                                userRole: widget.userRole,
                              ),
                        );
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
                          padding: EdgeInsets.zero,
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
                              InfoField(
                                text: t.timestamp,
                                image: AppImages.date,
                              ),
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
      ),
    );
  }
}
