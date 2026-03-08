import 'dart:async';

import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Orders/logic/cubit/orders_cubit.dart';
import 'package:chainly/Feature/Shared/utils/order_card.dart';
import 'package:chainly/Feature/Manager/Orders/presentation/widgets/search_filter_row.dart';
import 'package:chainly/Feature/Shared/Orders/presentation/screens/order_details_screen.dart';

class OrdersScreen extends StatefulWidget {
  final UserRole userRole;
  final Widget? floatingActionButton;

  const OrdersScreen({
    super.key,
    required this.userRole,
    this.floatingActionButton,
  });

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  int currentPage = 1;
  int totalPages = 1;
  int totalCount = 0;
  final int pageSize = 10;
  final TextEditingController _searchController = TextEditingController();
  String? selectedStatus;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadOrders();
    });
  }

  void _loadOrders() {
    context.read<OrdersCubit>().getAllOrders(
      userRole: widget.userRole,
      page: currentPage,
      pageSize: pageSize,
      search: _searchController.text.isNotEmpty ? _searchController.text : null,
      status: selectedStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchFilterRow(
                  controller: _searchController,
                  onSearchChanged: (value) {
                    _debounce?.cancel();
                    _debounce = Timer(const Duration(milliseconds: 500), () {
                      currentPage = 1;
                      _loadOrders();
                    });
                  },
                  onFilterApplied: (status) {
                    selectedStatus = status;
                    currentPage = 1;
                    _loadOrders();
                  },
                ),
                verticalSpace(15),
                Text("Orders", style: AppTextStyles.body1()),
                verticalSpace(16),
                // Orders list driven by OrdersCubit
                Expanded(
                  child: BlocBuilder<OrdersCubit, OrdersState>(
                    builder: (context, state) {
                      if (state is OrdersLoading) {
                        return Center(
                          child: CupertinoActivityIndicator(
                            color: AppColors.primary,
                            radius: 15,
                          ),
                        );
                      }

                      if (state is OrdersError) {
                        return AppErrorWidget.fromError(
                          error: state.message,
                          onRetry: () => _loadOrders(),
                        );
                      }

                      if (state is OrdersLoaded) {
                        final ordersResponse = state.ordersResponse;
                        final items = ordersResponse.items;

                        // update pagination info from response
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (mounted) {
                            setState(() {
                              totalPages = ordersResponse.totalPages > 0
                                  ? ordersResponse.totalPages
                                  : 1;
                              currentPage = ordersResponse.pageNumber > 0
                                  ? ordersResponse.pageNumber
                                  : currentPage;
                              totalCount = ordersResponse.totalCount;
                            });
                          }
                        });

                        if (items.isEmpty) {
                          return Center(
                            child: Text(
                              'No orders found',
                              style: AppTextStyles.body1(),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: EdgeInsets.zero,
                          itemCount: items.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (_, index) => OrderCard(
                            order: items[index],
                            userRole: widget.userRole,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => OrderDetailsScreen(
                                    order: items[index],
                                    userRole: widget.userRole,
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      }

                      // Initial / fallback
                      return const SizedBox.shrink();
                    },
                  ),
                ),
                // Pagination controls
                verticalSpace(20),
                AppPagination(
                  currentPage: currentPage,
                  totalPages: totalPages,
                  totalCount: totalCount,
                  pageSize: pageSize,

                  onPageChanged: (page) {
                    setState(() => currentPage = page);
                    _loadOrders();
                  },
                ),
                verticalSpace(10),
              ],
            ),
          ),
        ),
        floatingActionButton: widget.floatingActionButton,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
