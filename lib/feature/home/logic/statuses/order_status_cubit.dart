import 'package:chainly/feature/home/data/models/statuses/order_status_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import '../../data/repos/order_status_repo.dart';

part 'order_status_state.dart';

class OrderStatusCubit extends Cubit<OrderStatusState> {
  final OrderStatusRepo orderStatusRepo;

  OrderStatusCubit(this.orderStatusRepo) : super(OrderStatusInitial());

  Future<void> fetchOrderStatuses() async {
    emit(OrderStatusLoading());
    try {
      final response = await orderStatusRepo.getAllStatuses();
      emit(OrderStatusLoaded(response.items));
    } catch (e) {
      emit(OrderStatusError(e.toString()));
    }
  }

  Future<void> handleScannedOrder({
    required int statusId,
    required String barcode,
  }) async {
    try {
      print('Scanned barcode: $barcode with statusId: $statusId');

      emit(OrderStatusUpdated());
    } catch (e) {
      emit(OrderStatusError('Failed to handle scanned order: $e'));
    }
  }

  void reset() {
    emit(OrderStatusInitial());
  }
}
