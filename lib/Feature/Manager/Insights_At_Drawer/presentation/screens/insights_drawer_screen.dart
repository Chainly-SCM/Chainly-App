import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/reports_list_card.dart';
import 'package:chainly/Feature/Shared/utils/insights_summary_card.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/screens/insights_filter_screen.dart';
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
  static final ProductLine _allProductionLine = ProductLine(
    id: -1,
    lineName: 'All',
    description: 'All production lines',
  );

  DateTime? _startDate;
  DateTime? _endDate;
  String _startDateApi = '';
  String _endDateApi = '';
  ProductLine? _selectedProductLine;
  int _currentPage = 1;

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

  void _loadReportSummary({int? pageNumber}) {
    final selectedId = _selectedProductLine?.id;
    final int? productionLineId;
    final bool isAllSelected;

    if (selectedId == null) {
      productionLineId = widget.productionLineId;
      isAllSelected = widget.productionLineId == null;
    } else if (selectedId == -1) {
      productionLineId = null;
      isAllSelected = true;
    } else {
      productionLineId = selectedId;
      isAllSelected = false;
    }

    _currentPage = pageNumber ?? _currentPage;
    context.read<ReportSummaryCubit>().fetchReportSummary(
      productionLineId: productionLineId,
      startDate: isAllSelected ? '' : _startDateApi,
      endDate: isAllSelected ? '' : _endDateApi,
      pageNumber: _currentPage,
    );
  }

  void _onProductLineSelected(ProductLine? productLine) {
    setState(() {
      _selectedProductLine = productLine;
      _currentPage = 1;
    });
    _loadReportSummary(pageNumber: 1);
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
        _currentPage = 1;
      });
      _loadReportSummary(pageNumber: 1);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProductionLinesCubit, ProductionLinesState>(
          listener: (context, state) {
            if (state is ProductionLinesLoaded) {
              final initialLine = widget.productionLineId != null
                  ? state.productLines.firstWhere(
                      (line) => line.id == widget.productionLineId,
                      orElse: () => _allProductionLine,
                    )
                  : _allProductionLine;

              setState(() {
                _selectedProductLine = initialLine;
                _currentPage = 1;
              });
              _loadReportSummary(pageNumber: 1);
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
          verticalSpace(40),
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
  //================== Used Widgets  ==========================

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
    return Column(
      children: [
        InsightsSummaryCard(
          defectedCount: summary.defectiveProductsCount,
          flawlessCount: summary.nonDefectiveProductsCount,
          defectPercent: summary.defectRate,
        ),

        verticalSpace(30),
        ReportsListCard(
          reports: summary.reports,
          currentPage: summary.pageNumber,
          totalPages: summary.totalPages,
          totalCount: summary.totalCount,
          onPageChanged: (page) {
            _loadReportSummary(pageNumber: page);
          },
        ),
      ],
    );
  }
}
