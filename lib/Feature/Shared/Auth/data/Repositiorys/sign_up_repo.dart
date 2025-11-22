import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/networking/api_error.dart';
import 'package:chainly/Core/networking/api_exceptions.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_request_model.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/customer_sign_up_request.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_response_model.dart';
import 'package:dio/dio.dart';

class SignUpRepo {
  final ApiService apiService;
  SignUpRepo(this.apiService);

  Future<SignUpResponse> register(SignUpRequest request) async {
    try {
      final response = await apiService.post(
        ApiConstants.register,
        data: request.toJson(),
      );
      return SignUpResponse.fromJson(response.data);
    } on DioException catch (e) {
      // Ensure the error is handled and a non-nullable result is not omitted.
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }

  Future<SignUpResponse> registerCustomer(CustomerSignUpRequest request) async {
    try {
      final response = await apiService.post(
        ApiConstants.registerCustomer,
        data: request.toJson(),
      );
      return SignUpResponse.fromJson(response.data);
    } on DioException catch (e) {
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
