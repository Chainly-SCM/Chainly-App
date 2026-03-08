import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/progress_indicators.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/Feature/Shared/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/screens/insights_filter_screen.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/defected_products_card.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/error_state.dart';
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
      child: Scaffold(
        body: BlocBuilder<ReportSummaryCubit, ReportSummaryState>(
          builder: (context, state) {
            if (state is ReportSummaryLoading) {
              return centeredCupertinoLoader();
            } else if (state is ReportSummaryError) {
              return ErrorState(
                message: state.message,
                onRetry: _loadReportSummary,
              );
            } else if (state is ReportSummaryLoaded) {
              return _buildContent(state.summary);
            } else {
              // Initial state - show screen with production line selector
              return _buildInitialContent();
            }
          },
        ),
      ),
    );
  }

  Widget _buildInitialContent() {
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
          verticalSpace(20),

          // Production Line Selector Section
          ProductionLineSelectorCard(
            selectedProductLine: _selectedProductLine,
            onProductLineSelected: _onProductLineSelected,
          ),
          verticalSpace(20),

          // Show placeholder when no data is loaded yet
          Container(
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
          ),
        ],
      ),
    );
  }

  Widget _buildContent(ReportSummaryModel summary) {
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

          ProgressIndicators(summary: summary),
          verticalSpace(30),

          ProductionLineSelectorCard(
            selectedProductLine: _selectedProductLine,
            onProductLineSelected: _onProductLineSelected,
          ),
          const SizedBox(height: 20),

          DefectedProductsCard(summary: summary),
        ],
      ),
    );
  }
}
