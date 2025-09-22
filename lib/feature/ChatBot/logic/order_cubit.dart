import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/ChatBot/data/repos/order_repository.dart';
import 'package:chainly/feature/ChatBot/logic/order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository repository;

  OrderCubit(this.repository) : super(OrderInitial());

  Future<void> updateOrder(int orderId) async {
    try {
      await repository.updateOrder(orderId);
    } catch (e) {
      print('❌ Error in OrderCubit: $e');
    }
  }
}
