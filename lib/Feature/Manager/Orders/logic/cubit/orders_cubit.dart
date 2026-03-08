import 'package:bloc/bloc.dart';
import 'package:chainly/Feature/Manager/Orders/data/models/order_reponse_model.dart';
import 'package:chainly/Feature/Manager/Orders/data/repos/orders_repo.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

part 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository ordersRepository;

  OrdersCubit(this.ordersRepository) : super(OrdersInitial());

  /// Fetch all orders from the repository
  /// Fetch all orders from the repository. Supports server-side pagination.
  Future<void> getAllOrders({
    required UserRole userRole,
    int page = 1,
    int pageSize = 10,
    String? search,
    String? status,
  }) async {
    emit(OrdersLoading());
    try {
      final ordersResponse = await ordersRepository.getAllOrders(
        userRole: userRole,
        page: page,
        pageSize: pageSize,
        search: search,
        status: status,
      );
      emit(OrdersLoaded(ordersResponse));
    } on DioException catch (e) {
      emit(OrdersError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }
}
