import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:dio/dio.dart';
import 'package:chainly/Core/helpers/exports.dart';
import '../../../data/models/Signup/sign_up_request_model.dart';
import '../../../data/models/Signup/customer_sign_up_request.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo signUpRepo;
  SignUpCubit(this.signUpRepo) : super(SignUpInitial());

  Future<void> register(SignUpRequest request) async {
    emit(SignUpLoading());
    try {
      final response = await signUpRepo.register(request);
      await CacheHelper.set(
        key: CacheConstants.userFirstName,
        value: request.fullName.split(" ").first,
      );
      // persist role for later navigation/login decisions
      await CacheHelper.set(key: CacheConstants.userRole, value: 'Customer');
      emit(SignUpSuccess(request.email, response.message));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is DioException) {
        if (error.response?.data != null &&
            error.response?.data["message"] != null) {
          errorMessage = error.response!.data["message"];
        }
      }
      emit(SignUpFailure(errorMessage));
    }
  }

  Future<void> registerCustomer(CustomerSignUpRequest request) async {
    emit(SignUpLoading());
    try {
      final response = await signUpRepo.registerCustomer(request);
      await CacheHelper.set(
        key: CacheConstants.userFirstName,
        value: request.fullName.split(" ").first,
      );
      emit(SignUpSuccess(request.email, response.message));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is DioException) {
        if (error.response?.data != null &&
            error.response?.data["message"] != null) {
          errorMessage = error.response!.data["message"];
        }
      }
      emit(SignUpFailure(errorMessage));
    }
  }
}
