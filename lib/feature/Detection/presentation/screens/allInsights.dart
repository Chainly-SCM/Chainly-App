import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/feature/Detection/presentation/screens/filter_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AllInsightsScreen extends StatefulWidget {
  const AllInsightsScreen({super.key});

  @override
  State<AllInsightsScreen> createState() => _AllInsightsScreenState();
}

class _AllInsightsScreenState extends State<AllInsightsScreen> {
  int currentPage = 1;
  final int itemsPerPage = 10; // Adjust based on your API's default page size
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

  /// Helper method to safely calculate defect rate percentage
  String _safeDefectRateText(int defectiveCount, int totalProducts) {
    if (totalProducts <= 0) return '0.0';
    final rate = (defectiveCount / totalProducts) * 100;
    if (rate.isNaN || rate.isInfinite) return '0.0';
    return rate.toStringAsFixed(1);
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

  String _formatDateForDisplay(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        return "Today";
      } else if (difference.inDays == 1) {
        return "Yesterday";
      } else if (difference.inDays < 7) {
        return "${difference.inDays} days ago";
      } else {
        return "${date.day.toString().padLeft(2, '0')}/"
            "${date.month.toString().padLeft(2, '0')}/"
            "${date.year}";
      }
    } catch (e) {
      return dateString; // Return original if parsing fails
    }
  }

  Widget _buildSearchFilterRow() {
    bool hasActiveFilters = startDate != null || endDate != null;

    return Row(
      children: [
        Expanded(
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                SizedBox(width: 8),
                Icon(Icons.search, color: Colors.grey),
                SizedBox(width: 8),
                Text("Search...", style: TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        _buildIconButton(
          onTap: _openFilterScreen,
          icon: Icons.filter_list,
          hasActiveFilter: hasActiveFilters,
        ),
        if (hasActiveFilters) ...[
          const SizedBox(width: 8),
          _buildIconButton(
            onTap: _clearFilters,
            icon: Icons.clear,
            hasActiveFilter: false,
          ),
        ],
      ],
    );
  }

  Widget _buildIconButton({
    VoidCallback? onTap,
    required IconData icon,
    bool hasActiveFilter = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: 40,
        decoration: BoxDecoration(
          color: hasActiveFilter ? Colors.blue.shade100 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: hasActiveFilter ? Colors.blue : Colors.black),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<ReportsCubit, ReportsState>(
          builder: (context, state) {
            print(
              '🏗️ AllInsights: BlocBuilder state changed to: ${state.runtimeType}',
            );
            if (state is GetReportsSuccess) {
              print(
                '📊 AllInsights: Success state with ${state.reportsResponse.reports.length} reports',
              );
            } else if (state is ReportsError) {
              print('❌ AllInsights: Error state: ${state.message}');
            }
            return Column(
              children: [
                const SizedBox(height: 30),
                _buildSearchFilterRow(),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "All Generated Insights",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (startDate != null || endDate != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Filtered',
                          style: TextStyle(
                            color: Colors.blue.shade700,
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
                const SizedBox(height: 10),

                // Reports List
                if (state is GetReportsLoading && currentPage == 1)
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (state is ReportsError)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 48,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Error fetching reports',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            state.message,
                            style: const TextStyle(color: Colors.red),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadReports,
                            child: const Text("Try Again"),
                          ),
                        ],
                      ),
                    ),
                  )
                else if (state is GetReportsSuccess &&
                    state.reportsResponse.reports.isEmpty)
                  const Expanded(
                    child: Center(
                      child: Text(
                        "No insights available",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    ),
                  )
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

                        // Debug print to see what data we're getting
                        print(
                          '📊 Report data: ID=${report.reportId}, VideoName=${report.videoName}, TotalProducts=${report.totalProducts}, DefectiveCount=${report.defectiveCount}, ProductionLine=${report.productionLine.lineName}',
                        );

                        // Handle cases where defect data might be missing
                        final hasDefectData = report.totalProducts > 0;
                        final defectRate = hasDefectData
                            ? _safeDefectRateText(
                                report.defectiveCount,
                                report.totalProducts,
                              )
                            : 'N/A';

                        return Container(
                          height: 80,
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: ListTile(
                            leading: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: hasDefectData
                                    ? (report.defectiveCount > 0
                                          ? Colors.red.withOpacity(0.2)
                                          : Colors.green.withOpacity(0.2))
                                    : Colors.grey.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Image.asset(AppImages.defected
                              
                              ),
                            ),
                            title: Text(
                              'Based on "${report.videoName}"',
                              style: AppTextStyles.urbanist14Medium(),
                            ),
                            subtitle: Text(
                              hasDefectData
                                  ? '${_formatDateForDisplay(report.reportDate)} \n· ${report.productionLine.lineName} · Defect Rate: $defectRate%'
                                  : '${_formatDateForDisplay(report.reportDate)} · Analysis pending',
                            ),
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                Routes.oneInsightDetails,
                                arguments: report.reportId,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),

                // Loading indicator at bottom when loading more
                if (state is GetReportsLoading && currentPage > 1)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.0),
                    child: Center(child: CircularProgressIndicator()),
                  ),

                // Pagination controls
                if (state is GetReportsSuccess &&
                    state.reportsResponse.totalPages > 1)
                  _buildPaginationControls(state.reportsResponse.totalPages),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPaginationControls(int totalPages) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: currentPage > 1
                  ? () {
                      setState(() {
                        currentPage--;
                      });
                      _loadReports();
                    }
                  : null,
            ),

            ..._buildPageNumbers(totalPages),

            IconButton(
              icon: const Icon(Icons.chevron_right, size: 20),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              onPressed: currentPage < totalPages
                  ? () {
                      setState(() {
                        currentPage++;
                      });
                      _loadReports();
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPageNumbers(int totalPages) {
    List<Widget> pages = [];

    if (totalPages <= 4) {
      for (int i = 1; i <= totalPages; i++) {
        pages.add(_buildPageButton(i));
      }
    } else {
      // First 3 numbers
      for (int i = 1; i <= 3; i++) {
        pages.add(_buildPageButton(i));
      }

      if (currentPage > 3 && currentPage < totalPages - 2) {
        pages.add(const Text("...", style: TextStyle(color: Colors.grey)));
        pages.add(_buildPageButton(currentPage));
      }

      pages.add(const Text("...", style: TextStyle(color: Colors.grey)));

      pages.add(_buildPageButton(totalPages));
    }

    return pages;
  }

  Widget _buildPageButton(int page) {
    bool isSelected = currentPage == page;
    return InkWell(
      onTap: () {
        setState(() {
          currentPage = page;
        });
        _loadReports();
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14),
        child: Text(
          "$page",
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}
