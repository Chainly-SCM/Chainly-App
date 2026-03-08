import 'package:chainly/Feature/Manager/Home/data/models/prediction/prediction_model.dart';
import 'package:chainly/Feature/Manager/Home/data/models/prediction/product_model.dart';
import 'package:chainly/Feature/Manager/Home/logic/forecasting_cubit/forecasting_state.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chainly/Feature/Manager/Home/data/repos/forecasting_repo.dart';

class ForecastingCubit extends Cubit<ForecastingState> {
  ForecastingCubit(this.repo) : super(ForecastingInitial());

  final ForecastingRepo repo;
  List<ProductModel> products = [];
  ProductsResponse? _lastResponse;
  final Map<String, PredictionResponse> _predictions = {};

  Future<void> getTopProducts(int count) async {
    emit(LoadingProducts());
    try {
      products = await repo.getTopProducts(count);
      emit(ProductsLoaded(products));
    } on DioException catch (e) {
      emit(ProductsError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> getAllProducts({
    int pageNumber = 1,
    int pageSize = 10,
    String search = '',
  }) async {
    // For explicit pagination (not infinite scroll) show the loading
    // state so the UI replaces the list with the new page's items.
    emit(LoadingProducts());

    try {
      final response = await repo.getAllProducts(
        pageNumber: pageNumber,
        pageSize: pageSize,
        search: search,
      );

      _lastResponse = response;
      products = response.items;

      emit(PaginatedProductsLoaded(response));
    } on DioException catch (e) {
      emit(ProductsError(ApiExceptions.handleError(e).message));
    } catch (e) {
      emit(ProductsError(e.toString()));
    }
  }

  Future<void> predictOneProduct(String id) async {
    emit(LoadingPrediction(products: products, productId: id));

    try {
      final prediction = await repo.predictOneProduct(id);

      _predictions[id] = prediction;

      emit(
        PredictionLoaded(
          prediction: prediction,
          products: products,
          productId: id,
        ),
      );
    } on DioException catch (e) {
      emit(
        PredictionError(
          message: ApiExceptions.handleError(e).message,
          products: products,
          productId: id,
        ),
      );
    } catch (e) {
      emit(
        PredictionError(
          message: e.toString(),
          products: products,
          productId: id,
        ),
      );
    }
  }

  PredictionResponse? getPredictionForProduct(String productId) {
    return _predictions[productId];
  }
}
