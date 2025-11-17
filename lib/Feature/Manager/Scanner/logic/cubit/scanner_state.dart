import 'package:equatable/equatable.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/order_status_model.dart';

abstract class ScannerState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ScannerInitial extends ScannerState {}

class ScannerLoading extends ScannerState {}

class ScannerStatusesLoaded extends ScannerState {
  final List<OrderStatus> statuses;
  ScannerStatusesLoaded(this.statuses);
  @override
  List<Object?> get props => [statuses];
}

class ScannerError extends ScannerState {
  final String message;
  ScannerError(this.message);
  @override
  List<Object?> get props => [message];
}

class ScannerCreating extends ScannerState {}

class ScannerCreated extends ScannerState {
  final String message;
  ScannerCreated(this.message);
  @override
  List<Object?> get props => [message];
}
