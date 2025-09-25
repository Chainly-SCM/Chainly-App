import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/feature/ChatBot/data/repos/order_repository.dart';
import 'package:chainly/feature/ChatBot/logic/order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderRepository repository;

  OrderCubit(this.repository) : super(OrderInitial());

  Future<void> trackOrder(int orderId) async {
    print("🤖 OrderCubit - Starting order lookup for ID: $orderId");
    emit(OrderLoading());

    try {
      final message = await repository.trackOrderById(orderId);
      print("🤖 OrderCubit - Received message: $message");
      emit(OrderLoadedMessage(message));
    } catch (e) {
      print("🤖 OrderCubit - Error occurred: $e");
      final errorMessage =
          "❌ Sorry, I couldn't process your request. Please try again later.";
      emit(OrderError(errorMessage));
    }
  }

  @Deprecated('Use trackOrder instead')
  Future<void> updateOrder(int orderId) async {
    return trackOrder(orderId);
  }

  void reset() {
    emit(OrderInitial());
  }
}
