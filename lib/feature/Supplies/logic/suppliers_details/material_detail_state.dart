part of 'material_detail_cubit.dart';

abstract class MaterialDetailState extends Equatable {
  const MaterialDetailState();

  @override
  List<Object> get props => [];
}

class MaterialDetailInitial extends MaterialDetailState {}

class MaterialDetailLoading extends MaterialDetailState {}

class MaterialDetailLoaded extends MaterialDetailState {
  final CarbonFootprintResponse material;

  const MaterialDetailLoaded(this.material);

  @override
  List<Object> get props => [material];
}

class MaterialDetailError extends MaterialDetailState {
  final String message;

  const MaterialDetailError(this.message);

  @override
  List<Object> get props => [message];
}