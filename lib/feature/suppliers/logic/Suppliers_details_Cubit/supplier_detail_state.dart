part of 'supplier_detail_cubit.dart';

abstract class SupplierDetailState {}

class SupplierDetailInitial extends SupplierDetailState {}

class SupplierDetailLoading extends SupplierDetailState {}

class SupplierDetailLoaded extends SupplierDetailState {
  final SupplierDetail supplier;

  SupplierDetailLoaded(this.supplier);
}

class SupplierDetailError extends SupplierDetailState {
  final String message;

  SupplierDetailError(this.message);
}
