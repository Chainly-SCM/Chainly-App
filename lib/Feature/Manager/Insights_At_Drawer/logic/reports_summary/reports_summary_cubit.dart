import 'package:bloc/bloc.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/models/report_summary_model.dart';
import 'package:chainly/Feature/Manager/Insights_At_Drawer/data/repos/report_summary_repo.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'reports_summary_state.dart';

class ReportSummaryCubit extends Cubit<ReportSummaryState> {
  final ReportSummaryRepo repo;

  ReportSummaryCubit(this.repo) : super(ReportSummaryInitial());

  Future<void> fetchReportSummary({
    required int productionLineId,
    required String startDate,
    required String endDate,
    int pageNumber = 1,
    int pageSize = 10,
  }) async {
    emit(ReportSummaryLoading());

    try {
      final summary = await repo.getReportSummary(
        productionLineId: productionLineId,
        startDate: startDate,
        endDate: endDate,
        pageNumber: pageNumber,
        pageSize: pageSize,
      );

      emit(ReportSummaryLoaded(summary));
    } on DioException catch (e) {
      emit(ReportSummaryError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ReportSummaryError(e.toString()));
    }
  }
}
