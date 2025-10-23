import 'package:bloc/bloc.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:equatable/equatable.dart';

part 'suppliers_state.dart';

class SuppliersCubit extends Cubit<SuppliersState> {
  final SuppliersRepository repository;
  String? _currentSort; // 'asc' or 'desc'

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
        sortType: sortType ?? _currentSort,
      );

      // store the effective sort type
      if (sortType != null) _currentSort = sortType;

      emit(SuppliersLoaded(resp));
    } catch (e) {
      emit(SuppliersError(e.toString()));
    }
  }

  /// Toggle sort between asc/desc and reload first page
  Future<void> sortSuppliersByDistance() async {
    _currentSort = (_currentSort == 'asc') ? 'desc' : 'asc';
    await loadSuppliers(page: 1, pageSize: 10, sortType: _currentSort);
  }
}
