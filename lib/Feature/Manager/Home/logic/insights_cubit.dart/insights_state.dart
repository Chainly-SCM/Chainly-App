part of 'insights_cubit.dart';

abstract class InsightsState {}

class InsightsInitial extends InsightsState {}

class InsightsLoading extends InsightsState {}

class InsightsSuccess extends InsightsState {
  final InsightsModel insights;

  InsightsSuccess(this.insights);
}

class InsightsFailure extends InsightsState {
  final String errorMessage;

  InsightsFailure(this.errorMessage);
}
