import 'package:chainly/feature/analysis/data/models/reports/report_mode.dart';
import 'package:chainly/feature/analysis/data/repos/reports_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'report_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  final ReportsRepository reportsRepository;

  ReportsCubit(this.reportsRepository) : super(ReportsInitial());

  /// Store session ID with production line ID
  Future<void> storeSessionId(String sessionId, int productionLineId) async {
    emit(StoreSessionLoading());

    try {
      final response = await reportsRepository.storeSessionId(
        sessionId,
        productionLineId,
      );

      emit(StoreSessionSuccess(response));
    } catch (e) {
      emit(ReportsError(e.toString()));
    }
  }

  /// Get all reports with pagination
  Future<void> getAllReports({
    int pageNumber = 1,
    int pageSize = 10,
    String? startDate,
    String? endDate,
  }) async {
    emit(GetReportsLoading());

    try {
      final reportsResponse = await reportsRepository.getAllReports(
        pageNumber: pageNumber,
        pageSize: pageSize,
        startDate: startDate,
        endDate: endDate,
      );

      emit(GetReportsSuccess(reportsResponse));
    } catch (e) {
      emit(ReportsError(e.toString()));
    }
  }

  /// Get report by ID
  Future<void> getReportById(int reportId) async {
    emit(GetReportByIdLoading());

    try {
      final report = await reportsRepository.getReportById(reportId);

      emit(GetReportByIdSuccess(report));
    } catch (e) {
      emit(ReportsError(e.toString()));
    }
  }

  /// Reset to initial state
  void reset() {
    emit(ReportsInitial());
  }
}
