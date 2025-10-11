import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/ChatBot/data/repos/order_repository.dart';
import 'package:chainly/feature/ChatBot/logic/order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository repository;

  OrderCubit(this.repository) : super(OrderInitial());

  Future<void> trackOrder(int orderCode) async {
    print("🤖 OrderCubit - Starting order lookup for ID: $orderCode");
    emit(OrderLoading());

    try {
      final message = await repository.trackOrderByCode(orderCode);
      print("🤖 OrderCubit - Received message: $message");
      emit(OrderLoadedMessage(message));
    } catch (e) {
      print("🤖 OrderCubit - Error occurred: $e");
      final errorMessage =
          "❌ Sorry, I couldn't process your request. Please try again later.";
      emit(OrderError(errorMessage));
    }
  }


  void reset() {
    emit(OrderInitial());
  }
}
