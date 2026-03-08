import 'package:bloc/bloc.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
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
    } on DioException catch (e) {
      emit(SupplierDetailError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(SupplierDetailError(e.toString()));
    }
  }
}
