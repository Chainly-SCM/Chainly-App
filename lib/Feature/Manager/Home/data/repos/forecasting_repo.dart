import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Feature/Manager/Home/data/models/prediction/prediction_model.dart';
import 'package:chainly/Feature/Manager/Home/data/models/prediction/product_model.dart';
import 'package:dio/dio.dart';

class ForecastingRepo {
  final ApiService apiService;
  ForecastingRepo(this.apiService);

  Future<List<ProductModel>> getTopProducts(int count) async {
    try {
      final response = await apiService.get(
        '${ApiConstants.getProductByCount}$count',
      );
      return (response.data as List)
          .map((item) => ProductModel.fromJson(item))
          .toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch top products',
      );
    }
  }

  Future<ProductsResponse> getAllProducts({
    int pageNumber = 1,
    int pageSize = 10,
    String search = '',
  }) async {
    try {
      final queryParams = {
        'pageNumber': pageNumber.toString(),
        'pageSize': pageSize.toString(),
        'search': search,
      };

      final response = await apiService.get(
        ApiConstants.getAllProducts,
        queryParameters: queryParams,
      );
      return ProductsResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch products',
      );
    }
  }

  Future<PredictionResponse> predictOneProduct(String productId) async {
    final dio = Dio(
      BaseOptions(
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        validateStatus: (status) => status != null && status < 500,
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        contentType: 'application/json',
        responseType: ResponseType.json,
      ),
    );

    try {
      final response = await dio.post(
        ApiConstants.predictOneProduct,
        data: {'product_id': int.parse(productId)},
      );

      if (response.statusCode != 200) {
        throw Exception(
          'Failed to predict demand: ${response.data['message'] ?? 'Unknown error'}',
        );
      }

      return PredictionResponse.fromJson(response.data);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) {
        throw Exception(
          'Connection error: The API endpoint might be unreachable or blocked by CORS policy. '
          'Please ensure you are running in a supported environment and the API is accessible.',
        );
      }
      throw Exception(
        e.response?.data['message'] ?? 'Prediction failed: ${e.message}',
      );
    } catch (e) {
      throw Exception('Failed to process prediction: $e');
    } finally {
      dio.close(); // Clean up the Dio instance
    }
  }

  Future<PredictionResponse> predictMultipleProducts(
    List<String> productIds,
  ) async {
    try {
      final response = await apiService.post(
        ApiConstants.predictMultipleProducts,
        data: {'product_ids': productIds},
      );
      return PredictionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Batch prediction failed');
    }
  }
}
