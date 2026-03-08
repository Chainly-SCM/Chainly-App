import 'package:bloc/bloc.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import '../../data/repos/order_tracking_repo.dart';
import '../../data/models/tracking_model.dart';
import 'package:chainly/Feature/Shared/utils/enums.dart';

part 'order_tracking_state.dart';

class OrderTrackingCubit extends Cubit<OrderTrackingState> {
  final OrderTrackingRepository repository;

  OrderTrackingCubit(this.repository) : super(OrderTrackingInitial());

  Future<void> fetchTrackings(int orderId, {required UserRole userRole}) async {
    emit(OrderTrackingLoading());
    try {
      final items = await repository.getOrderTracking(
        orderId,
        userRole: userRole,
      );
      emit(OrderTrackingLoaded(items));
    } on DioException catch (e) {
      emit(OrderTrackingError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(OrderTrackingError(e.toString()));
    }
  }
}
