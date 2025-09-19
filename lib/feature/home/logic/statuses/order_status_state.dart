part of 'order_status_cubit.dart';

@immutable
abstract class OrderStatusState {}

class OrderStatusInitial extends OrderStatusState {}

class OrderStatusLoading extends OrderStatusState {}

class OrderStatusLoaded extends OrderStatusState {
  final List<OrderStatus> statuses;
  OrderStatusLoaded(this.statuses);
}

class OrderStatusUpdated extends OrderStatusState {}
class OrderStatusError extends OrderStatusState {
  final String message;
  OrderStatusError(this.message);
}
