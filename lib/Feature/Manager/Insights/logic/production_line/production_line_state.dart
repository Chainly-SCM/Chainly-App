// logic/cubit/production_lines_state.dart
part of 'production_line_cubit.dart';

abstract class ProductionLinesState extends Equatable {
  const ProductionLinesState();

  @override
  List<Object> get props => [];
}

class ProductionLinesInitial extends ProductionLinesState {}

class ProductionLinesLoading extends ProductionLinesState {}

class ProductionLinesLoaded extends ProductionLinesState {
  final List<ProductLine> productLines;

  const ProductionLinesLoaded(this.productLines);

  @override
  List<Object> get props => [productLines];
}

class ProductionLinesError extends ProductionLinesState {
  final String message;

  const ProductionLinesError(this.message);

  @override
  List<Object> get props => [message];
}
