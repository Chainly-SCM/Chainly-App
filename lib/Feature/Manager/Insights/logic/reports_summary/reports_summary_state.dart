// states/report_summary_state.dart
part of 'reports_summary_cubit.dart';

abstract class ReportSummaryState extends Equatable {
  const ReportSummaryState();

  @override
  List<Object> get props => [];
}

class ReportSummaryInitial extends ReportSummaryState {}

class ReportSummaryLoading extends ReportSummaryState {}

class ReportSummaryLoaded extends ReportSummaryState {
  final ReportSummaryModel summary;

  const ReportSummaryLoaded(this.summary);

  @override
  List<Object> get props => [summary];
}

class ReportSummaryError extends ReportSummaryState {
  final String message;

  const ReportSummaryError(this.message);

  @override
  List<Object> get props => [message];
}
