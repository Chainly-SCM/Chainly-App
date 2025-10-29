import 'package:bloc/bloc.dart';
import 'package:chainly/core/networking/api_exceptions.dart';
import 'package:meta/meta.dart';
import 'package:chainly/feature/Supplies/data/repos/suppliers_repository.dart';
import 'package:chainly/feature/Supplies/data/models/suppliers/supplier_item.dart'; // ✅ correct model import

import 'package:dio/dio.dart';
part 'suppliers_state.dart';

class SuppliersCubit extends Cubit<SuppliersState> {
  final SuppliersRepository repo;
  SuppliersCubit(this.repo) : super(SuppliersInitial());

  int _currentPage = 1;
  int _totalPages = 1;
  final List<SupplierItem> _suppliers = [];

  int get currentPage => _currentPage;
  int get totalPages => _totalPages;
  List<SupplierItem> get suppliers => List.unmodifiable(_suppliers);

  Future<void> loadSuppliers({
    required int materialId,
    int page = 1,
    String search = '',
    String sortOrder = '',
  }) async {
    try {
      emit(SuppliersLoading(oldData: _suppliers));

      final res = await repo.fetchSuppliers(
        materialId: materialId,
        pageNumber: page,
        sortOrder: sortOrder,
        search: search,
      );

      _currentPage = res.pageNumber;
      _totalPages = res.totalPages;
      _suppliers
        ..clear()
        ..addAll(res.suppliers);

      emit(
        SuppliersLoaded(
          data: _suppliers,
          totalPages: _totalPages,
          materialName: res.name,
          materialCarbon: res.carbonFootprint,
        ),
      );
    } on DioException catch (dioErr) {
      ApiExceptions.handleError(dioErr);

      final message = ApiExceptions.handleError(
        dioErr,
        defaultMessage: 'Failed to load suppliers.',
      );
      emit(
        SuppliersError(
          message: message.message,
          oldData: List.unmodifiable(_suppliers),
        ),
      );
    } catch (e) {
      emit(
        SuppliersError(
          message: 'Something went wrong. Please try again later.',
          oldData: List.unmodifiable(_suppliers),
        ),
      );
    }
  }
}
