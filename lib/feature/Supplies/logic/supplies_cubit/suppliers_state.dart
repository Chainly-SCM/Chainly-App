part of 'suppliers_cubit.dart';

@immutable
abstract class SuppliersState {}

class SuppliersInitial extends SuppliersState {}

class SuppliersLoading extends SuppliersState {
  final List<SupplierItem> oldData;
  SuppliersLoading({this.oldData = const []});
}

class SuppliersLoaded extends SuppliersState {
  final List<SupplierItem> data;
  final int totalPages;
  final String materialName;
  final String materialCarbon;
  SuppliersLoaded({
    required this.data,
    required this.totalPages,
    required this.materialName,
    required this.materialCarbon,
  });
}


class SuppliersError extends SuppliersState {
  final String message;
  final List<SupplierItem> oldData;

  SuppliersError({
    required this.message,
    this.oldData = const [],
  });
}
