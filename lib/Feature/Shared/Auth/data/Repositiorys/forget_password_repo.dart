import 'package:chainly/Core/networking/api_constants.dart';
import 'package:chainly/Core/networking/api_error.dart';
import 'package:chainly/Core/networking/api_exceptions.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/forget_password/forget_password_model.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/forget_password/forget_password_response.dart';
import 'package:dio/dio.dart';

class ForgretPasswordRepo {
  final ApiService apiService;
  ForgretPasswordRepo(this.apiService);

  Future<ForgetPasswordResponse> forgetPassword(String email) async {
    try {
      final request = ForgetPasswordRequest(email: email);

      final response = await apiService.post(
        ApiConstants.forgotPassword,
        data: request.toJson(),
      );
      if (response.data == null || response.data.toString().isEmpty) {
        return ForgetPasswordResponse(message: "Request sent successfully");
      }

      if (response.data is String) {
        return ForgetPasswordResponse(message: response.data);
      }

      return ForgetPasswordResponse.fromJson(response.data);
    } on DioException catch (e) {
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
