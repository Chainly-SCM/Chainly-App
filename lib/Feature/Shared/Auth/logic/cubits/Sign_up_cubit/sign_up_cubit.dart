import 'package:dio/dio.dart';

import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/sign_up_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/customer_sign_up_request.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_request_model.dart';

part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  final SignUpRepo signUpRepo;
  SignUpCubit(this.signUpRepo) : super(SignUpInitial());

  Future<void> register(SignUpRequest request) async {
    emit(SignUpLoading());
    try {
      final response = await signUpRepo.register(request);
      await CacheHelper.set(
        key: CacheConstants.userName,
        value: request.fullName,
      );
      // persist role for later navigation/login decisions (manager registration)
      await CacheHelper.set(key: CacheConstants.userRole, value: 'Manager');
      emit(SignUpSuccess(request.email, response.message));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is ApiError) {
        errorMessage = error.message;
      }

      if (error is DioException) {
        final data = error.response?.data;
        // Prefer explicit message if present
        if (data != null) {
          try {
            if (data is Map && data["message"] != null) {
              errorMessage = data["message"].toString();
            } else if (data is Map && data["errors"] != null) {
              // Build readable message from validation errors map
              final errors = data["errors"];
              if (errors is Map) {
                final parts = <String>[];
                errors.forEach((key, value) {
                  if (value is List) {
                    parts.add('$key: ${value.join(', ')}');
                  } else {
                    parts.add('$key: $value');
                  }
                });
                errorMessage = parts.join('\n');
              } else {
                errorMessage = errors.toString();
              }
            } else {
              errorMessage = data.toString();
            }
          } catch (_) {
            errorMessage = error.toString();
          }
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
        key: CacheConstants.userName,
        value: request.fullName,
      );
      // persist role for later navigation/login decisions (customer registration)
      await CacheHelper.set(key: CacheConstants.userRole, value: 'Customer');
      emit(SignUpSuccess(request.email, response.message));
    } catch (error) {
      String errorMessage = error.toString();

      if (error is ApiError) {
        errorMessage = error.message;
      }

      if (error is DioException) {
        final data = error.response?.data;
        if (data != null) {
          try {
            if (data is Map && data["message"] != null) {
              errorMessage = data["message"].toString();
            } else if (data is Map && data["errors"] != null) {
              final errors = data["errors"];
              if (errors is Map) {
                final parts = <String>[];
                errors.forEach((key, value) {
                  if (value is List) {
                    parts.add('$key: ${value.join(', ')}');
                  } else {
                    parts.add('$key: $value');
                  }
                });
                errorMessage = parts.join('\n');
              } else {
                errorMessage = errors.toString();
              }
            } else {
              errorMessage = data.toString();
            }
          } catch (_) {
            errorMessage = error.toString();
          }
        }
      }
      emit(SignUpFailure(errorMessage));
    }
  }
}
