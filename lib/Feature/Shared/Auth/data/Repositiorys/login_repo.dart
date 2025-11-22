import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/networking/api_error.dart';
import 'package:chainly/Core/networking/api_exceptions.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/login/login_request_model.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/login/login_response_model.dart';
import 'package:dio/dio.dart';

class LoginRepo {
  final ApiService apiService;
  LoginRepo(this.apiService);

  Future<LoginResponse> login(
    String email,
    String password, {
    bool rememberMe = false,
    required bool isCustomer,
  }) async {
    try {
      final request = LoginRequest(
        email: email,
        password: password,
        rememberMe: rememberMe,
        isCustomer: isCustomer,
      );

      final response = await apiService.post(
        ApiConstants.login,
        data: request.toJson(),
      );

      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
