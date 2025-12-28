

import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/Feature/Manager/Home/data/models/insights/insights_model.dart';
import 'package:dio/dio.dart';

class InsightsRepo {
  final ApiService apiService;
  InsightsRepo(this.apiService);

  Future<InsightsModel> getAllInsights() async {
    try {
      final response = await apiService.get(
        ApiConstants.getAllInsights,
      );
      return InsightsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(
        e.response?.data['message'] ?? 'Failed to fetch insights',
      );
    }
  }
} 
