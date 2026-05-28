import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/filter_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/all_insights/insight_list_tile.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/all_insights/insights_search_filter.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/all_insights/insights_status_views.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Shared/utils/app_pagination_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllInsightsScreen extends StatefulWidget {
  const AllInsightsScreen({super.key});

  @override
  State<AllInsightsScreen> createState() => _AllInsightsScreenState();
}

class _AllInsightsScreenState extends State<AllInsightsScreen> {
  int currentPage = 1;
  final int itemsPerPage = 10;
  String? startDate;
  String? endDate;

  @override
  void initState() {
    super.initState();
    print('🚀 AllInsights: initState - Loading reports');
    _loadReports();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Check if we should refresh when returning from other screens
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args?['refresh'] == true) {
      print('🔄 AllInsights: Refreshing due to navigation args');
      _loadReports();
    }
  }

  void _loadReports() {
    print(
      '🔄 AllInsights: Loading reports - Page: $currentPage, PageSize: $itemsPerPage',
    );
    context.read<ReportsCubit>().getAllReports(
      pageNumber: currentPage,
      pageSize: itemsPerPage,
      startDate: startDate,
      endDate: endDate,
    );
  }

  void _openFilterScreen() async {
    final result = await Navigator.push<Map<String, String?>>(
      context,
      MaterialPageRoute(
        builder: (context) => FilterDataction(
          initialStartDate: startDate,
          initialEndDate: endDate,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        startDate = result['startDate'];
        endDate = result['endDate'];
        currentPage = 1; // Reset to first page when filtering
      });
      _loadReports();
    }
  }

  void _clearFilters() {
    setState(() {
      startDate = null;
      endDate = null;
      currentPage = 1;
    });
    _loadReports();
  }

  String _getFilterText() {
    if (startDate != null && endDate != null) {
      return 'Showing insights from ${_formatDateString(startDate!)} to ${_formatDateString(endDate!)}';
    } else if (startDate != null) {
      return 'Showing insights from ${_formatDateString(startDate!)}';
    } else if (endDate != null) {
      return 'Showing insights until ${_formatDateString(endDate!)}';
    }
    return '';
  }

  String _formatDateString(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return "${date.day.toString().padLeft(2, '0')}/"
          "${date.month.toString().padLeft(2, '0')}/"
          "${date.year}";
    } catch (e) {
      return dateString; // Return original if parsing fails
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              print(
                '🏗️ AllInsights: BlocBuilder state changed to: ${state.runtimeType}',
              );
              return Column(
                children: [
                  InsightsSearchFilter(
                    onFilterTap: _openFilterScreen,
                    onClearFilters: _clearFilters,
                    hasActiveFilters: startDate != null || endDate != null,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "All Generated Insights",
                        style: AppTextStyles.body1Medium(),
                      ),
                      verticalSpace(30),
                      if (startDate != null || endDate != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Filtered',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (startDate != null || endDate != null) ...[
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        _getFilterText(),
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],

                  verticalSpace(20),

                  // Reports List
                  if (state is GetReportsLoading && currentPage == 1)
                    const Expanded(child: InsightsLoadingView())
                  else if (state is ReportsError)
                    Expanded(
                      child: InsightsErrorView(
                        message: state.message,
                        onRetry: _loadReports,
                      ),
                    )
                  else if (state is GetReportsSuccess &&
                      state.reportsResponse.reports.isEmpty)
                    const Expanded(child: InsightsEmptyView())
                  else
                    Expanded(
                      child: ListView.builder(
                        itemCount: state is GetReportsSuccess
                            ? state.reportsResponse.reports.length
                            : 0,
                        itemBuilder: (context, index) {
                          if (state is! GetReportsSuccess) {
                            return const SizedBox.shrink();
                          }
                          final report = state.reportsResponse.reports[index];
                          return InsightListTile(report: report);
                        },
                      ),
                    ),

                  // Loading indicator at bottom when loading more
                  if (state is GetReportsLoading && currentPage > 1)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: centeredCupertinoLoader(color: AppColors.primary),
                    ),

                  // Pagination controls
                  if (state is GetReportsSuccess &&
                      state.reportsResponse.totalPages > 1)
                    AppPagination(
                      currentPage: currentPage,
                      totalPages: state.reportsResponse.totalPages,
                      onPageChanged: (page) {
                        setState(() {
                          currentPage = page;
                        });
                        _loadReports();
                      },
                      totalCount: state.reportsResponse.totalCount,
                      pageSize: state.reportsResponse.pageSize,
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
