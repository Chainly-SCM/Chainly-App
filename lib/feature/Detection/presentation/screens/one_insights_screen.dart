import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/helpers/format_date.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:chainly/feature/Detection/logic/cubit/report/report_cubit.dart';

class OneInsightsScreen extends StatefulWidget {
  final int? reportId;
  const OneInsightsScreen({super.key, this.reportId});

  @override
  State<OneInsightsScreen> createState() => _OneInsightsScreenState();
}

class _OneInsightsScreenState extends State<OneInsightsScreen> {
  int currentPage = 1;
  final int itemsPerPage = 3;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<ReportsCubit>().getReportById(widget.reportId!);
    });
  }

  /// Helper method to safely calculate percentage and avoid Infinity/NaN errors
  int _safePercentage(double value) {
    if (value.isNaN || value.isInfinite) {
      return 0;
    }
    return (value * 100).round().clamp(0, 100);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<ReportsCubit, ReportsState>(
            builder: (context, state) {
              if (state is GetReportByIdLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              } else if (state is GetReportByIdSuccess) {
                final report = state.report;

                // Debug print to see what data we're getting
                print('🔍 OneInsights: Report data received:');
                print('   - ReportId: ${report.reportId}');
                print('   - TotalProducts: ${report.totalProducts}');
                print('   - DefectiveCount: ${report.defectiveCount}');
                print('   - NonDefectiveCount: ${report.nonDefectiveCount}');
                print('   - ProductionLine: ${report.productionLine.lineName}');

                final totalProducts = report.totalProducts;
                final defectiveCount = report.defectiveCount;
                final nonDefectiveCount = report.nonDefectiveCount;

                final defectRate = (totalProducts > 0)
                    ? (defectiveCount / totalProducts).clamp(0.0, 1.0)
                    : 0.0;
                final successRate = (totalProducts > 0)
                    ? (nonDefectiveCount / totalProducts).clamp(0.0, 1.0)
                    : 0.0;

                print(
                  '   - Calculated DefectRate: $defectRate (${_safePercentage(defectRate)}%)',
                );
                print(
                  '   - Calculated SuccessRate: $successRate (${_safePercentage(successRate)}%)',
                );

                // Create items list from report data
                final items = [
                  {
                    "id": "# ${report.reportId}",
                    "date": formatDateForDisplay(report.reportDate),
                  },
                ];

                int totalPages = (items.length / itemsPerPage).ceil();
                int startIndex = (currentPage - 1) * itemsPerPage;
                int endIndex = (startIndex + itemsPerPage).clamp(
                  0,
                  items.length,
                );
                final currentItems = items.sublist(startIndex, endIndex);

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// 🔙 Header with back button
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_ios, size: 20),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            "Insights",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            formatDateForDisplay(report.reportDate),
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircularPercentIndicator(
                            radius: 70,
                            lineWidth: 20,
                            percent: successRate,
                            progressColor: const Color(0xFF2C9984),
                            backgroundColor: Colors.grey.shade200,
                            circularStrokeCap: CircularStrokeCap.round,
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${_safePercentage(successRate)}%",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Flawless",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF2C9984),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 1, height: 70),
                          CircularPercentIndicator(
                            radius: 70,
                            lineWidth: 20,
                            percent: defectRate,
                            progressColor: const Color(0xFFE57373),
                            backgroundColor: Colors.grey.shade200,
                            circularStrokeCap: CircularStrokeCap.round,
                            center: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${_safePercentage(defectRate)}%",
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text(
                                  "Defected",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFE57373),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),

                      Card(
                        color: const Color(0xffF6F6F6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 12, 10, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// 🟥 Defected Products
                              Row(
                                children: [
                                  Image.asset(
                                    AppImages.defected,
                                    width: 24,
                                    height: 24,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    "Defected Products",
                                    style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: report.defectiveCount > 0
                                          ? const Color(
                                              0xFFE57373,
                                            ).withOpacity(0.2)
                                          : const Color(
                                              0xFF2C9984,
                                            ).withOpacity(0.2),
                                    ),
                                    child: Text(
                                      report.defectiveCount > 0
                                          ? "${report.defectiveCount} of ${report.totalProducts} defected"
                                          : " ${report.nonDefectiveCount} of ${report.totalProducts} defected",
                                      style: TextStyle(
                                        color: report.defectiveCount > 0
                                            ? const Color(0xFFE57373)
                                            : const Color(0xFF2C9984),
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 15),

                              /// 🏭 Production Line
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      AppImages.factory,
                                      width: 24,
                                      height: 24,
                                      fit: BoxFit.contain,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      report.productionLine.lineName,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Conditional content based on defect count
                              report.defectiveCount > 0
                                  ? SizedBox(
                                      height: 230,
                                      child: ListView.builder(
                                        itemCount: currentItems.length,
                                        itemBuilder: (context, index) {
                                          final item = currentItems[index];
                                          return Container(
                                            margin: const EdgeInsets.only(
                                              bottom: 12,
                                            ),
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              children: [
                                                Container(
                                                  padding: const EdgeInsets.all(
                                                    8,
                                                  ),
                                                  width: 40,
                                                  height: 40,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xffE6E6E6,
                                                      ),
                                                      width: 1,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          15,
                                                        ),
                                                  ),
                                                  child: Image.asset(
                                                    AppImages.order,
                                                    width: 21,
                                                    height: 21,
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      item["id"]!,
                                                      style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    Text(
                                                      item["date"]!,
                                                      style: const TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.black54,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    )
                                  : Container(
                                      height: 230,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: const Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.info_outline,
                                              size: 48,
                                              color: Color(0xFF2C9984),
                                            ),
                                            SizedBox(height: 16),
                                            Text(
                                              "Not Available",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: Color(0xFF2C9984),
                                              ),
                                            ),
                                            SizedBox(height: 8),
                                            Text(
                                              "No defective products found",
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: Colors.black54,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                              // Show pagination only when there are defective products
                              if (report.defectiveCount > 0)
                                /// 🔢 Pagination
                                Center(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.chevron_left,
                                            size: 20,
                                          ),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: currentPage > 1
                                              ? () {
                                                  setState(() {
                                                    currentPage--;
                                                  });
                                                }
                                              : null,
                                        ),
                                        ..._buildPageNumbers(totalPages),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.chevron_right,
                                            size: 20,
                                          ),
                                          padding: EdgeInsets.zero,
                                          constraints: const BoxConstraints(),
                                          onPressed: currentPage < totalPages
                                              ? () {
                                                  setState(() {
                                                    currentPage++;
                                                  });
                                                }
                                              : null,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              } else if (state is ReportsError) {
                return Center(child: Text('Error: ${state.message}'));
              }
              return const Center(child: Text('No report data available'));
            },
          ),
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
