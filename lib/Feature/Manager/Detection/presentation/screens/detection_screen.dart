import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/detection_actions_row.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/recent_insights_header.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/report_item.dart';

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
              verticalSpace(10),
              Text(
                'Defect Detection',
                style: AppTextStyles.body1Medium(color: AppColors.black500),
              ),
              verticalSpace(15),
              // Upload / Record row
              const DetectionActionsRow(),

              const SizedBox(height: 24),

              // Header row
              const RecentInsightsHeader(),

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
                              style: AppTextStyles.urbanist18Medium(
                                fontSize: 18,
                                color: Colors.black54,
                              ),
                            ),
                          );
                        }

                        return ListView.builder(
                          itemCount: reports.length,
                          itemBuilder: (context, index) {
                            return ReportItem(report: reports[index]);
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
}
