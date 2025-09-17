import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:chainly/feature/Supplies/data/models/materials/material_item.dart';
import 'package:chainly/feature/Supplies/data/repos/materials_repository.dart';

part 'all_materials_state.dart';

class AllMaterialsCubit extends Cubit<MaterialsState> {
  final MaterialsRepository repository;

  int currentPage = 1;
  int totalPages = 1;
  bool _hasMore = true;
  final List<MaterialItem> _materials = [];
  String _sortOrder = 'asc'; // <--- NEW

  AllMaterialsCubit(this.repository) : super(MaterialsInitial());

  String get sortOrder => _sortOrder;

  Future<void> loadMaterials({
    int pageNumber = 1,
    String search = '',
    bool loadMore = false,
    String? sortOrder,
  }) async {
    emit(
      MaterialsLoading(
        oldData: _materials,
        isFirstFetch: pageNumber == 1 && !loadMore,
      ),
    );

    final result = await repository.fetchMaterials(
      pageNumber: pageNumber,
      search: search,
      sortOrder: sortOrder ?? _sortOrder, // pass current order if none
    );

    if (pageNumber == 1) _materials.clear();
    _materials.addAll(result.items);
    currentPage = pageNumber;
    totalPages = result.totalPages;
    _hasMore = currentPage < totalPages;

    emit(
      MaterialsLoaded(
        data: List.unmodifiable(_materials),
        totalPages: totalPages,
        sortOrder: _sortOrder,
      ),
    );
  }

  void toggleSort() {
    _sortOrder = _sortOrder == 'asc' ? 'desc' : 'asc';
    loadMaterials(pageNumber: 1, sortOrder: _sortOrder);
  }
}
