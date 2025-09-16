import 'package:bloc/bloc.dart';
import 'package:chainly/feature/Supplies/data/models/material_suppliers_model.dart';
import 'package:chainly/feature/Supplies/data/repos/material_repo.dart';
import 'package:chainly/feature/Supplies/data/models/material_model.dart';
import 'package:equatable/equatable.dart';

part 'material_detail_state.dart';

class MaterialDetailCubit extends Cubit<MaterialDetailState> {
  final MaterialRepo materialRepo;

  MaterialDetailCubit(this.materialRepo) : super(MaterialDetailInitial());

  Future<void> getMaterialById(int id) async {
    emit(MaterialDetailLoading());
    try {
      final material = await materialRepo.getMaterialById(id);
      emit(MaterialDetailLoaded(material));
    } catch (e) {
      emit(MaterialDetailError(e.toString()));
    }
  }
}
