import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Core/helpers/format_date.dart';
import 'package:chainly/Core/utils/screen_header.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:chainly/Feature/Manager/Detection/Real_time/Presentation/real_time_dashboard_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/filter_screen.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/screens/product_line_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:chainly/Core/helpers/ui_helpers.dart';

class DetectionScreen extends StatefulWidget {
  const DetectionScreen({super.key});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Check if we should refresh (coming back from analysis)
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    debugPrint('🏠 DetectionScreen didChangeDependencies - args: $args');
    if (args != null && args['shouldRefresh'] == true) {
      debugPrint('🏠 Should refresh detected, waiting 1.5 seconds for API...');
      // Add a small delay to allow the API to process the new report
      Future.delayed(const Duration(milliseconds: 1500), () {
        if (mounted) {
          debugPrint('🏠 Triggering refresh after delay');
          _refreshReports();
        }
      });
    }
  }

  void _loadReports() {
    // Fetch reports when the screen loads
    Future.microtask(() {
      if (mounted) {
        context.read<ReportsCubit>().getAllReports(pageNumber: 1, pageSize: 6);
      }
    });
  }

  Future<void> _refreshReports() async {
    debugPrint('🔄 _refreshReports called');
    if (mounted) {
      context.read<ReportsCubit>().getAllReports(pageNumber: 1, pageSize: 6);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeader(text: "Defect Detection"),
              const SizedBox(height: 24),
              // Upload / Record row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ProductionLineScreen(isUploadMode: true),
                          ),
                        );
                      },
                      child: _actionCard(
                        image: AppImages.upload,
                        text: "Upload a video to analyse",
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ProductionLineScreen(isUploadMode: false),
                          ),
                        );
                      },
                      child: _actionCard(
                        image: AppImages.record,
                        text: "Record Video",
                      ),
                    ),
                  ),
                   
                  
                  const SizedBox(width: 12),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const RealTimeDashboard(),
                          ),
                        );
                      },
                      child: _actionCard(
                        image: AppImages.upload,
                        text: "ٌReal-time Detection",
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Last Generated Insights",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, Routes.allInsights);
                    },
                    child: const Text(
                      "See All",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.teal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Reports list
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refreshReports,
                  child: BlocBuilder<ReportsCubit, ReportsState>(
                    builder: (context, reportState) {
                      if (reportState is GetReportsLoading) {
                        return centeredCupertinoLoader();
                      } else if (reportState is GetReportsSuccess) {
                        final reports = reportState.reportsResponse.reports;
                        debugPrint(
                          '📊 GetReportsSuccess - reports count: ${reports.length}',
                        );

                        if (reports.isEmpty) {
                          return Center(
                            child: Text(
                              "No insights available yet",
                              style: AppTextStyles.urbanist14Medium(
                                fontSize: 18,
                                color: Colors.black54,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: reports.length,
                          itemBuilder: (context, index) {
                            final report = reports[index];

                            // Safe defect rate calculation
                            final totalProducts = report.totalProducts;
                            final defectiveCount = report.defectiveCount;
                            final defectRateText = totalProducts > 0
                                ? (defectiveCount / totalProducts * 100)
                                      .toStringAsFixed(1)
                                : '0.0';

                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: ListTile(
                                leading: Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: defectiveCount > 0
                                        ? Colors.red.withOpacity(0.2)
                                        : Colors.teal.shade50,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(7),
                                    child: Image.asset(
                                      AppImages.insights,
                                      fit: BoxFit.cover,
                                      width: 10,
                                      height: 10,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  'Based on "${report.videoName}"',
                                  style: AppTextStyles.urbanist14Medium(),
                                ),
                                subtitle: Text(
                                  '${formatDateForDisplay(report.reportDate)} · \n',
                                  // 'Defect Rate: $defectRateText%',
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
                        );
                      } else if (reportState is ReportsError) {
                        return Center(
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
                                reportState.message,
                                style: const TextStyle(color: Colors.red),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<ReportsCubit>().getAllReports(
                                    pageNumber: 1,
                                    pageSize: 6,
                                  );
                                },
                                child: const Text("Try Again"),
                              ),
                            ],
                          ),
                        );
                      }

                      return centeredCupertinoLoader();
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

  Widget _actionCard({required String image, required String text}) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.teal.shade50,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              image,
              width: 21,
              height: 21,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(fontSize: 14, color: Color(0xFF3EA397)),
          ),
        ],
      ),
    );
  }
}
