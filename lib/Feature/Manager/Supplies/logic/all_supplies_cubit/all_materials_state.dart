part of 'all_materials_cubit.dart';

@immutable
abstract class MaterialsState {}

class MaterialsInitial extends MaterialsState {}

class MaterialsLoading extends MaterialsState {
  final List<MaterialItem> oldData;
  final bool isFirstFetch;

  MaterialsLoading({required this.oldData, this.isFirstFetch = false});
}

class MaterialsLoaded extends MaterialsState {
  final List<MaterialItem> data;
  final int totalPages;
  final int totalCount;
  final String sortOrder;
  MaterialsLoaded({
    required this.data,
    required this.totalPages,
    required this.totalCount,
    required this.sortOrder,
  });
}

class MaterialsError extends MaterialsState {
  final String message;
  final List<MaterialItem> oldData;

  MaterialsError({required this.message, this.oldData = const []});
}
