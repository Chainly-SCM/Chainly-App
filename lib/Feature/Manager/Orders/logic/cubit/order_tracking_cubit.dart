import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repos/order_tracking_repo.dart';
import '../../data/models/tracking_model.dart';

part 'order_tracking_state.dart';

class OrderTrackingCubit extends Cubit<OrderTrackingState> {
  final OrderTrackingRepository repository;

  OrderTrackingCubit(this.repository) : super(OrderTrackingInitial());

  Future<void> fetchTrackings(int orderId) async {
    emit(OrderTrackingLoading());
    try {
      final items = await repository.getOrderTracking(orderId);
      emit(OrderTrackingLoaded(items));
    } catch (e) {
      emit(OrderTrackingError(e.toString()));
    }
  }
}
