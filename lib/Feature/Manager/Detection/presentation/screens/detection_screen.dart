import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Manager/Detection/logic/cubit/report/report_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/detection_actions_row.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/recent_insights_header.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/report_item.dart';

class DetectionScreen extends StatefulWidget {
  const DetectionScreen({super.key});

  @override
  State<DetectionScreen> createState() => _DetectionScreenState();
}

class _DetectionScreenState extends State<DetectionScreen> {
  bool _hasHandledShouldRefresh = false;
  bool _isFetchingReports = false;
  DateTime? _lastReportsRequestAt;
  static const Duration _reportsRequestCooldown = Duration(milliseconds: 700);

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // Check if we should refresh (coming back from analysis)
    final rawArgs = ModalRoute.of(context)?.settings.arguments;
    final Map<String, dynamic>? args = rawArgs is Map
        ? rawArgs.map((key, value) => MapEntry(key.toString(), value))
        : null;
    debugPrint('🏠 DetectionScreen didChangeDependencies - args: $args');
    if (!_hasHandledShouldRefresh &&
        args != null &&
        args['shouldRefresh'] == true) {
      _hasHandledShouldRefresh = true;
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
      _fetchReports();
    });
  }

  Future<void> _fetchReports({bool force = false}) async {
    if (!mounted) return;

    if (_isFetchingReports) {
      debugPrint('⏭️ Skipping report fetch: request already in flight');
      return;
    }

    final now = DateTime.now();
    final hasRecentRequest =
        _lastReportsRequestAt != null &&
        now.difference(_lastReportsRequestAt!) < _reportsRequestCooldown;

    if (!force && hasRecentRequest) {
      debugPrint('⏭️ Skipping report fetch: within cooldown window');
      return;
    }

    _isFetchingReports = true;
    _lastReportsRequestAt = now;

    try {
      await context.read<ReportsCubit>().getAllReports(
        pageNumber: 1,
        pageSize: 6,
      );
    } finally {
      _isFetchingReports = false;
    }
  }

  Future<void> _refreshReports() async {
    debugPrint('🔄 _refreshReports called');
    await _fetchReports(force: true);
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
                        return AppErrorWidget.fromError(
                          error: reportState.message,
                          onRetry: () {
                            _fetchReports(force: true);
                          },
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
