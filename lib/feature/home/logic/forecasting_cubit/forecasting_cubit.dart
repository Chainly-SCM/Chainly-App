import 'package:chainly/feature/home/data/models/prediction_model.dart';
import 'package:chainly/feature/home/data/models/product_model.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/home/data/repos/forecasting_repo.dart';

class ForecastingCubit extends Cubit<ForecastingState> {
  ForecastingCubit(this.repo) : super(ForecastingInitial());

  final ForecastingRepo repo;
  List<ProductModel> products = [];
  ProductsResponse? _lastResponse;
  // تخزين التنبؤات لكل منتج
  final Map<String, PredictionResponse> _predictions = {};

  Future<void> getTopProducts(int count) async {
    emit(LoadingProducts());
    try {
      products = await repo.getTopProducts(count);
      emit(ProductsLoaded(products));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> getAllProducts({
    int pageNumber = 1,
    int pageSize = 10,
    String search = '',
  }) async {
    if (pageNumber == 1) {
      emit(LoadingProducts());
    } else {
      emit(LoadingMoreProducts(products: products, lastResponse: _lastResponse));
    }
    
    try {
      final response = await repo.getAllProducts(
        pageNumber: pageNumber,
        pageSize: pageSize,
        search: search,
      );
      
      _lastResponse = response;
      
      if (pageNumber == 1) {
        products = response.items;
      } else {
        products.addAll(response.items);
      }
      
      emit(PaginatedProductsLoaded(response));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> predictOneProduct(String id) async {
  emit(LoadingPrediction(products: products, productId: id));
  
  try {
    final prediction = await repo.predictOneProduct(id);
    
    _predictions[id] = prediction;
    
    emit(PredictionLoaded(
      prediction: prediction,
      products: products,
      productId: id,
    ));
  } catch (e) {
    emit(PredictionError(
      message: e.toString(),
      products: products,
      productId: id,
    ));
  }
}

  // دالة مساعدة للحصول على تنبؤ منتج محدد
  PredictionResponse? getPredictionForProduct(String productId) {
    return _predictions[productId];
  }
}