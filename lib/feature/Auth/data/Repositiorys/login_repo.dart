import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/networking/api_error.dart';
import 'package:chainly/core/networking/api_exceptions.dart';
import 'package:chainly/feature/Auth/data/models/Login/login_request_model.dart';
import 'package:chainly/feature/Auth/data/models/Login/login_response_model.dart';
import 'package:dio/dio.dart';

class LoginRepo {
  final ApiService apiService;
  LoginRepo(this.apiService);

  Future<LoginResponse> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);

      final response = await apiService.post(
        ApiConstants.login,
        data: request.toJson(),
      );

      return LoginResponse.fromJson(response.data);
    }on DioException catch (e) {
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
