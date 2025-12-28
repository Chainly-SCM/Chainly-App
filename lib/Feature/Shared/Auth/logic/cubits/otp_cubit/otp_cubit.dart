import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/validate_otp_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/otp/otp_request.dart';
import 'package:dio/dio.dart';
import 'package:chainly/core/helpers/exports.dart';
part 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final OtpRepo otpRepo;
  OtpCubit(this.otpRepo) : super(OtpInitial());

  Future<void> validateOtp(OtpRequest request) async {
    emit(OtpLoading());
    try {
      final response = await otpRepo.validateOtp(request);
      emit(OtpSuccess(response.message ?? "OTP validated successfully"));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is DioException) {
        if (error.response?.data != null &&
            error.response?.data["message"] != null) {
          errorMessage = error.response!.data["message"];
        }
      }
      emit(OtpFailure(errorMessage));
    }
  }
}
