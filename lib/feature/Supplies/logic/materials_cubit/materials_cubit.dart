import 'package:bloc/bloc.dart';
import 'package:chainly/feature/Supplies/data/models/material_model.dart';
import 'package:chainly/feature/Supplies/data/repos/material_repo.dart';
import 'package:equatable/equatable.dart';

part 'materials_state.dart';

class MaterialsCubit extends Cubit<MaterialsState> {
  final MaterialRepo materialRepo;

  MaterialsCubit(this.materialRepo) : super(MaterialsInitial());

  Future<void> getAllMaterials({
    int pageNumber = 1,
    int pageSize = 10,
    String search = '',
    String sortOrder = 'asc',
  }) async {
    emit(MaterialsLoading());
    try {
      final materials = await materialRepo.getAllMaterials(
        pageNumber: pageNumber,
        pageSize: pageSize,
        search: search,
        sortOrder: sortOrder,
      );
      emit(MaterialsLoaded(materials));
    } catch (e) {
      emit(MaterialsError(e.toString()));
    }
  }
}