import 'package:bloc/bloc.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:equatable/equatable.dart';

part 'suppliers_state.dart';

class SuppliersCubit extends Cubit<SuppliersState> {
  final SuppliersRepository repository;

  SuppliersCubit(this.repository) : super(SuppliersInitial());

  Future<void> loadSuppliers({
    int page = 1,
    int pageSize = 10,
    String? search,
    String? sortType,
  }) async {
    // If loading first page show full loader
    if (page == 1) emit(SuppliersLoading());

    try {
      final resp = await repository.getSuppliers(
        page: page,
        pageSize: pageSize,
        search: search,
        sortType: sortType,
      );

      emit(SuppliersLoaded(resp));
    } catch (e) {
      emit(SuppliersError(e.toString()));
    }
  }
}
