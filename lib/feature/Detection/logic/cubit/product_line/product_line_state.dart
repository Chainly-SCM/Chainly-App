part of 'product_line_cubit.dart';


@immutable
abstract class ProductionLineState {}

class ProductionLineInitial extends ProductionLineState {}

class ProductionLineLoading extends ProductionLineState {}

class ProductionLineCreating extends ProductionLineState {}

class ProductionLineLoaded extends ProductionLineState {
  final ProductLineResponse response;

  ProductionLineLoaded(this.response);
}

class ProductionLineCreated extends ProductionLineState {
  final ProductLine productLine;

  ProductionLineCreated(this.productLine);
}

class ProductionLineError extends ProductionLineState {
  final String message;

  ProductionLineError(this.message);
}
