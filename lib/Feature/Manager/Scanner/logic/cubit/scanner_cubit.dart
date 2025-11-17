// package:chainly/feature/scanner/presentation/cubit/scanner_cubit.dart
import 'package:chainly/Feature/Manager/Scanner/data/repos/orders_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'scanner_state.dart';
import 'package:chainly/Feature/Manager/Scanner/data/models/create_order_tracking_request.dart';

class ScannerCubit extends Cubit<ScannerState> {
  final ScannerRepository repository;

  ScannerCubit(this.repository) : super(ScannerInitial());

  Future<void> fetchStatuses() async {
    emit(ScannerLoading());
    try {
      final statuses = await repository.getStatuses();
      emit(ScannerStatusesLoaded(statuses));
    } catch (e) {
      emit(ScannerError(e.toString()));
    }
  }

  Future<void> createOrderTracking(CreateOrderTrackingRequest request) async {
    emit(ScannerCreating());
    try {
      final resp = await repository.createOrderTracking(request);
      emit(ScannerCreated(resp.message));
    } catch (e) {
      emit(ScannerError(e.toString()));
    }
  }

  void resetState() {
    emit(ScannerInitial());
  }
}
