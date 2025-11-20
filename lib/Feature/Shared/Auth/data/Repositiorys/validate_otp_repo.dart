import 'package:chainly/Core/networking/api_error.dart';
import 'package:chainly/Core/networking/api_exceptions.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/otp/otp_request.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/otp/otp_response.dart';
import 'package:dio/dio.dart';
import 'package:chainly/Core/helpers/exports.dart';

class OtpRepo {
  final ApiService apiService;
  OtpRepo(this.apiService);

  Future<OtpResponse> validateOtp(OtpRequest request) async {
    try {
      final response = await apiService.post(
        ApiConstants.validateOtp,
        data: request.toJson(),
      );
      if (response.data != null) {
        return OtpResponse.fromJson(response.data);
      } else {
        return OtpResponse(
          message: "OTP validated successfully",
          success: true,
        );
      }
    } on DioException catch (e) {
      ApiExceptions.handleError(e);
      throw ApiError(message: e.toString());
    } catch (e) {
      throw ApiError(message: e.toString());
    }
  }
}
