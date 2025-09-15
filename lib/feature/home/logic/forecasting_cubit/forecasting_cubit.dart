// forecasting_cubit.dart
import 'package:chainly/feature/home/data/models/product_model.dart';
import 'package:chainly/feature/home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/feature/home/data/repos/forecasting_repo.dart';

class ForecastingCubit extends Cubit<ForecastingState> {
  ForecastingCubit(this.repo) : super(ForecastingInitial());

  final ForecastingRepo repo;
  List<ProductModel> products = [];
  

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
    if (pageNumber == 1) emit(LoadingProducts());
    try {
      final response = await repo.getAllProducts(
        pageNumber: pageNumber,
        pageSize: pageSize,
        search: search,
      );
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
    emit(LoadingPrediction(products: products));
    try {
      final prediction = await repo.predictOneProduct(id);
    emit(PredictionLoaded(
  prediction: prediction,
  products: products,
));
    } catch (e) {
     emit(PredictionError(
  message: e.toString(),
  products: products,
));
    }
  }
}
