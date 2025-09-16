import 'package:chainly/feature/home/data/models/prediction/prediction_model.dart';
import 'package:chainly/feature/home/data/models/prediction/product_model.dart';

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
class LoadingMoreProducts extends ForecastingState {
  final List<ProductModel> products;
  final ProductsResponse? lastResponse;

  LoadingMoreProducts({
    required this.products,
    this.lastResponse,
  });

  @override
  List<Object?> get props => [products, lastResponse];
}

class PaginatedProductsError extends ForecastingState {
  final String message;
  PaginatedProductsError(this.message);
}

class LoadingPrediction extends ForecastingState {
  final List<ProductModel>? products;
  final String? productId; // معرف المنتج الذي يتم التنبؤ له
  LoadingPrediction({this.products, this.productId});
}




// إضافة معلمات اختيارية لتحديد المنتج الذي تم التنبؤ له
class PredictionLoaded extends ForecastingState {
  final PredictionResponse prediction;
  final List<ProductModel> products;
  final String? productId; // معرف المنتج الذي تم التنبؤ له

  PredictionLoaded({
    required this.prediction,
    required this.products,
    this.productId,
  });

  @override
  List<Object?> get props => [prediction, products, productId];
}

class PredictionError extends ForecastingState {
  final String message;
  final List<ProductModel> products;
  final String? productId; // معرف المنتج الذي فشل التنبؤ له

  PredictionError({
    required this.message,
    required this.products,
    this.productId,
  });

  @override
  List<Object?> get props => [message, products, productId];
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
