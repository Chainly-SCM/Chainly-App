import 'package:chainly/feature/home/data/models/prediction_model.dart';
import 'package:chainly/feature/home/data/models/product_model.dart';

abstract class ForecastingState {}

class ForecastingInitial extends ForecastingState {}

class LoadingProducts extends ForecastingState {}

class ProductsLoaded extends ForecastingState {
  final List<ProductModel> products;
  ProductsLoaded(this.products);
}

class ProductsError extends ForecastingState {
  final String message;
  ProductsError(this.message);
}

class PaginatedProductsLoaded extends ForecastingState {
  final ProductsResponse productsResponse;
  PaginatedProductsLoaded(this.productsResponse);
}

class PaginatedProductsError extends ForecastingState {
  final String message;
  PaginatedProductsError(this.message);
}

class LoadingPrediction extends ForecastingState {
  final List<ProductModel>? products;
  LoadingPrediction({this.products});
}

class PredictionLoaded extends ForecastingState {
  final List<ProductModel>? products;
  final PredictionResponse prediction;
  PredictionLoaded({
    required this.prediction,
    this.products,
  });
}

class PredictionError extends ForecastingState {
  final List<ProductModel>? products;
  final String message;
  PredictionError({
    required this.message,
    this.products,
  });
}

class LoadingBatchPrediction extends ForecastingState {}

class BatchPredictionLoaded extends ForecastingState {
  final List<PredictionResponse> predictions;
  BatchPredictionLoaded(this.predictions);
}

class BatchPredictionError extends ForecastingState {
  final String message;
  BatchPredictionError(this.message);
}
