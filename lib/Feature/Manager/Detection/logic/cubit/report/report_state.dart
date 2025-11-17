part of 'report_cubit.dart';


@immutable
abstract class ReportsState {}

class ReportsInitial extends ReportsState {}

// Store Session States
class StoreSessionLoading extends ReportsState {}

class StoreSessionSuccess extends ReportsState {
  final StoreSessionResponse response;

  StoreSessionSuccess(this.response);
}

// Get Reports States
class GetReportsLoading extends ReportsState {}

class GetReportsSuccess extends ReportsState {
  final ReportsResponse reportsResponse;

  GetReportsSuccess(this.reportsResponse);
}

// Get Report By ID States
class GetReportByIdLoading extends ReportsState {}

class GetReportByIdSuccess extends ReportsState {
  final Report report;

  GetReportByIdSuccess(this.report);
}

// Error State
class ReportsError extends ReportsState {
  final String message;

  ReportsError(this.message);
}
