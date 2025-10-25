import 'package:bloc/bloc.dart';
import 'package:chainly/feature/suppliers/data/repos/suppliers_repo.dart';
import 'package:equatable/equatable.dart';

part 'suppliers_state.dart';

class SuppliersCubit extends Cubit<SuppliersState> {
  final SuppliersRepository repository;
  String? _currentSort; // 'asc' or 'desc'
  String? _currentSearch; // last applied search term (null means no filter)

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
        // if caller provided a search use it, otherwise fall back to last stored
        // search term so pagination retains the same search filter.
        search: search ?? _currentSearch,
        sortType: sortType ?? _currentSort,
      );

      // store the effective sort type
      if (sortType != null) _currentSort = sortType;
      // store the effective search term
      if (search != null) {
        // treat empty string as clearing the search
        _currentSearch = search.isEmpty ? null : search;
      }

      emit(SuppliersLoaded(resp));
    } catch (e) {
      emit(SuppliersError(e.toString()));
    }
  }

  /// Called by the UI when the search input changes.
  /// This will set the current search term and reload page 1.
  Future<void> onSearchChanged(String? query) async {
    // normalize empty -> null
    _currentSearch = (query == null || query.isEmpty) ? null : query;
    await loadSuppliers(page: 1, pageSize: 10, search: _currentSearch);
  }

  /// Toggle sort between asc/desc and reload first page
  Future<void> sortSuppliersByDistance() async {
    _currentSort = (_currentSort == 'asc') ? 'desc' : 'asc';
    await loadSuppliers(page: 1, pageSize: 10, sortType: _currentSort);
  }
}
