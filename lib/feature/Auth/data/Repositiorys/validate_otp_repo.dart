import 'package:chainly/feature/Auth/data/models/otp/otp_request.dart';
import 'package:chainly/feature/Auth/data/models/otp/otp_response.dart';
import 'package:dio/dio.dart';
import 'package:chainly/core/helpers/exports.dart';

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
        return OtpResponse(message: "OTP validated successfully", success: true);
      }
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'OTP validation failed');
    }
  }
}
