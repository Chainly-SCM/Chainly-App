import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/progress_indicators.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/reports_list_card.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/screens/insights_filter_screen.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/defected_products_card.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/production_line_selector.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InsightsScreenAtDrawer extends StatefulWidget {
  final int? productionLineId;

  const InsightsScreenAtDrawer({super.key, this.productionLineId});

  @override
  State<InsightsScreenAtDrawer> createState() => _InsightsScreenAtDrawerState();
}

class _InsightsScreenAtDrawerState extends State<InsightsScreenAtDrawer> {
  DateTime? _startDate;
  DateTime? _endDate;
  String _startDateApi = '';
  String _endDateApi = '';
  ProductLine? _selectedProductLine;

  @override
  void initState() {
    super.initState();
    _initializeDates();
    _loadProductionLines();
  }

  void _initializeDates() {
    final now = DateTime.now();
    _endDate = now;
    _startDate = now.subtract(const Duration(days: 7));
    _startDateApi = _formatDateForApi(_startDate!);
    _endDateApi = _formatDateForApi(_endDate!);
  }

  String _formatDateForApi(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}T00:00:00.000Z";
  }

  void _loadProductionLines() {
    context.read<ProductionLinesCubit>().fetchProductionLines();
  }

  void _loadReportSummary() {
    final productionLineId =
        _selectedProductLine?.id ?? widget.productionLineId;

    if (productionLineId != null) {
      context.read<ReportSummaryCubit>().fetchReportSummary(
        productionLineId: productionLineId,
        startDate: _startDateApi,
        endDate: _endDateApi,
      );
    }
  }

  void _onProductLineSelected(ProductLine? productLine) {
    setState(() {
      _selectedProductLine = productLine;
    });
    _loadReportSummary();
  }

  Future<void> _openFilterScreen() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => InsightsFilterScreen(
          initialStartDate: _startDate,
          initialEndDate: _endDate,
        ),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _startDateApi = result['startDate'];
        _endDateApi = result['endDate'];
        _startDate = result['startDateDisplay'];
        _endDate = result['endDateDisplay'];
      });
      _loadReportSummary();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProductionLinesCubit, ProductionLinesState>(
          listener: (context, state) {
            if (state is ProductionLinesLoaded) {
              if (state.productLines.isNotEmpty) {
                final initialLine = widget.productionLineId != null
                    ? state.productLines.firstWhere(
                        (line) => line.id == widget.productionLineId,
                        orElse: () => state.productLines.first,
                      )
                    : state.productLines.first;

                setState(() {
                  _selectedProductLine = initialLine;
                });
                _loadReportSummary();
              }
            }
          },
        ),
      ],
      child: Scaffold(body: _buildContent()),
    );
  }

  Widget _buildContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(25),
          BackScreenHeader(
            context,
            text: "Insights",
            iconPath: AppImages.filter,
            ontap: _openFilterScreen,
          ),
          verticalSpace(30),

          // Production Line Selector - always visible
          ProductionLineSelectorCard(
            selectedProductLine: _selectedProductLine,
            onProductLineSelected: _onProductLineSelected,
          ),
          verticalSpace(20),

          // Report Summary Section - shows loading/error/data states
          _buildReportSummarySection(),
        ],
      ),
    );
  }

  Widget _buildReportSummarySection() {
    return BlocBuilder<ReportSummaryCubit, ReportSummaryState>(
      builder: (context, state) {
        if (state is ReportSummaryInitial) {
          // No production line selected yet
          return _buildPlaceholder();
        } else if (state is ReportSummaryLoading) {
          return _buildLoadingCards();
        } else if (state is ReportSummaryError) {
          return _buildErrorCard(state.message);
        } else if (state is ReportSummaryLoaded) {
          return _buildSummaryCards(state.summary);
        }
        return _buildPlaceholder();
      },
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.greyLight,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Text(
          'Select a production line to view insights',
          style: AppTextStyles.urbanist14Regular(color: Colors.grey),
        ),
      ),
    );
  }

  Widget _buildLoadingCards() {
    return Column(
      children: [
        // Loading skeleton for progress indicators
        Container(
          height: 120,
          decoration: BoxDecoration(
            color: AppColors.greyLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: centeredCupertinoLoader(),
        ),
        verticalSpace(20),
        // Loading skeleton for reports
        Container(
          height: 200,
          decoration: BoxDecoration(
            color: AppColors.greyLight,
            borderRadius: BorderRadius.circular(16),
          ),
          child: centeredCupertinoLoader(),
        ),
      ],
    );
  }

  Widget _buildErrorCard(String message) {
    return AppErrorWidget.fromError(
      error: message,
      onRetry: _loadReportSummary,
      compact: true,
    );
  }

  Widget _buildSummaryCards(ReportSummaryModel summary) {
    // TODO: Remove dummy reports when backend is ready
    final dummyReports = [
      Report(
        reportId: 1001,
        videoName: 'Inspection_Video_001.mp4',
        startedAt: '08 Mar. 2026 - 10:30AM',
        productionLineId: _selectedProductLine?.id ?? 1,
        productionLineName:
            _selectedProductLine?.lineName ?? 'Production Line 1',
        totalProducts: 120,
        defectiveProducts: 8,
        goodProducts: 112,
      ),
      Report(
        reportId: 1002,
        videoName: 'Inspection_Video_002.mp4',
        startedAt: '07 Mar. 2026 - 02:15PM',
        productionLineId: _selectedProductLine?.id ?? 1,
        productionLineName:
            _selectedProductLine?.lineName ?? 'Production Line 1',
        totalProducts: 95,
        defectiveProducts: 5,
        goodProducts: 90,
      ),
      Report(
        reportId: 1003,
        videoName: 'Inspection_Video_003.mp4',
        startedAt: '06 Mar. 2026 - 09:45AM',
        productionLineId: _selectedProductLine?.id ?? 1,
        productionLineName:
            _selectedProductLine?.lineName ?? 'Production Line 1',
        totalProducts: 150,
        defectiveProducts: 12,
        goodProducts: 138,
      ),
      Report(
        reportId: 1004,
        videoName: 'Inspection_Video_004.mp4',
        startedAt: '05 Mar. 2026 - 04:20PM',
        productionLineId: _selectedProductLine?.id ?? 1,
        productionLineName:
            _selectedProductLine?.lineName ?? 'Production Line 1',
        totalProducts: 80,
        defectiveProducts: 3,
        goodProducts: 77,
      ),
    ];

    return Column(
      children: [
        ProgressIndicators(summary: summary),
        verticalSpace(30),
        DefectedProductsCard(summary: summary),
        ReportsListCard(
          reports: dummyReports,
          currentPage: 1,
          totalPages: 10,
          onPageChanged: (page) {
            // TODO: Handle pagination logic when backend is ready
          },
        ),
      ],
    );
  }
}
