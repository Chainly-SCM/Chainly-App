import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/ChatBot/data/repos/order_repository.dart';
import 'package:chainly/feature/ChatBot/logic/order_state.dart';
class OrderCubit extends Cubit<OrderState> {
  final OrderRepository repository;

  OrderCubit(this.repository) : super(OrderInitial());

  Future<void> updateOrder(int orderId) async {
    emit(OrderLoading());
    try {
      final message = await repository.updateOrder(orderId);
      emit(OrderLoadedMessage(message));
    } catch (e) {
      emit(OrderError(e.toString()));
    }
  }
}
