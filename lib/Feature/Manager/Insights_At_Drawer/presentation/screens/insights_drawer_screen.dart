import 'package:chainly/Feature/Manager/Detection/data/models/product_lines/product_line_model.dart';
import 'package:chainly/Feature/Manager/Detection/data/models/reports/report_mode.dart';
import 'package:chainly/Feature/Manager/Detection/presentation/widgets/one_insights/insights_summary_card.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/progress_indicators.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:chainly/core/utils/back_screen_header.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/production_line/production_line_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/logic/reports_summary/reports_summary_cubit.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/screens/insights_filter_screen.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/defected_products_card.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/error_state.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/production_line_selector.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/presentation/widgets/enhanced_insight_card.dart';
import 'package:chainly/core/utils/app_pagination_widget.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/helpers/ui_helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const bool _kUseDummyData = true;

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

  final List<ProductLine> _dummyProductLines = [
    ProductLine(id: 0, lineName: 'All', description: ''),
    ProductLine(id: 1, lineName: 'Production Line 01', description: ''),
    ProductLine(id: 2, lineName: 'Production Line 02', description: ''),
  ];

  final List<Report> _dummyReports = List.generate(
    10,
    (index) => Report(
      reportId: 1009 + index,
      videoName: 'Video Name ${1009 + index}',
      reportDate: '2026-02-12T10:43:00.000Z',
      defectiveCount: 100,
      nonDefectiveCount: 300,
      totalProducts: 400,
      productionLine: ProductLine(id: 1, lineName: 'PL 01', description: ''),
    ),
  );

  @override
  void initState() {
    super.initState();
    _selectedProductLine = _dummyProductLines[0];
    if (!_kUseDummyData) {
      _initializeDates();
      _loadProductionLines();
    }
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
        body: _kUseDummyData
            ? _buildDummyContent()
            : BlocBuilder<ReportSummaryCubit, ReportSummaryState>(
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
                    return centeredCupertinoLoader();
                  }
                },
              ),
      ),
    );
  }

  Widget _buildDummyContent() {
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

          // Production Line Selector Section
          ProductionLineSelector(
            productLines: _dummyProductLines,
            selectedProductLine: _selectedProductLine,
            onProductLineSelected: (line) {
              setState(() {
                _selectedProductLine = line;
              });
            },
          ),
          verticalSpace(20),

          const InsightsSummaryCard(
            defectedCount: 100,
            flawlessCount: 300,
            defectPercent: 0.75,
          ),
          verticalSpace(20),

          Text(
            "Reports",
            style: AppTextStyles.urbanist16Bold(color: AppColors.darkGrey),
          ),
          verticalSpace(10),

          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _dummyReports.length,
            itemBuilder: (context, index) {
              return EnhancedInsightCard(report: _dummyReports[index]);
            },
          ),

          verticalSpace(20),
          // Dummy Pagination
          AppPagination(
            currentPage: 1,
            totalPages: 9,
            onPageChanged: (page) {},
            totalCount: 600,
            pageSize: 10,
          ),
          verticalSpace(10),
          Center(
            child: Text(
              "showing 10 :: 20 results out of 600",
              style: AppTextStyles.urbanist12Regular(color: Colors.grey),
            ),
          ),
          verticalSpace(20),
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

          BlocBuilder<ProductionLinesCubit, ProductionLinesState>(
            builder: (context, state) {
              if (state is ProductionLinesLoading) {
                return Center(
                  child: CupertinoActivityIndicator(color: AppColors.primary),
                );
              } else if (state is ProductionLinesError) {
                return Text('Error: ${state.message}');
              } else if (state is ProductionLinesLoaded) {
                return ProductionLineSelector(
                  productLines: state.productLines,
                  selectedProductLine: _selectedProductLine,
                  onProductLineSelected: _onProductLineSelected,
                );
              }
              return const SizedBox();
            },
          ),
          const SizedBox(height: 20),

          DefectedProductsCard(summary: summary),
        ],
      ),
    );
  }
}
