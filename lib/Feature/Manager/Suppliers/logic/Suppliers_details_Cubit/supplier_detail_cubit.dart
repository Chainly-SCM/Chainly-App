import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/repos/suppliers_repo.dart';
import 'package:chainly/Feature/Manager/Suppliers/data/models/supplier_detail_model.dart';

part 'supplier_detail_state.dart';

class SupplierDetailCubit extends Cubit<SupplierDetailState> {
  final SuppliersRepository repository;

  SupplierDetailCubit(this.repository) : super(SupplierDetailInitial());

  Future<void> loadSupplierDetail(int id) async {
    emit(SupplierDetailLoading());
    try {
      final supplier = await repository.getSupplierById(id);
      emit(SupplierDetailLoaded(supplier));
    } catch (e) {
      emit(SupplierDetailError(e.toString()));
    }
  }
}
