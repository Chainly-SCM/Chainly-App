import 'package:bloc/bloc.dart';
import 'package:chainly/core/config/token_storage.dart';
// removed unused imports: api_error and api_exceptions are not used here
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/login_repo.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/login/login_response_model.dart';
import 'package:dio/dio.dart';
import 'dart:async';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/networking/api_constants.dart';
import 'package:chainly/core/networking/api_service.dart';
import 'package:chainly/core/di/dependency_injection.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginRepo loginRepo;
  final TokenStorage _tokenStorage;

  LoginCubit(this.loginRepo, this._tokenStorage) : super(LoginInitial());

  Future<void> login(
    String email,
    String password, {
    bool rememberMe = false,
    required bool isCustomer,
  }) async {
    emit(LoginLoading());
    try {
      final response = await loginRepo
          .login(
            email,
            password,
            rememberMe: rememberMe,
            isCustomer: isCustomer,
          )
          .timeout(const Duration(seconds: 15));

      if (response.token.isNotEmpty) {
        final accessExpiry = DateTime.now().add(const Duration(days: 1));
        final refreshExpiry =
            response.refreshTokenExpiration ??
            DateTime.now().add(const Duration(days: 10));
        await _tokenStorage.saveToken(
          response.token,
          accessExpiry: accessExpiry,
          refreshExpiry: refreshExpiry,
          remember: rememberMe,
        );

        // Persist the user's name for later use on the home screens
        final fullName = response.fullName?.trim();
        if (fullName != null && fullName.isNotEmpty) {
          await CacheHelper.set(key: CacheConstants.userName, value: fullName);
        }
        // Determine actual role from backend using the saved token.
        try {
          final api = getIt<ApiService>();
          // If the user attempted customer login, try customer endpoint first
          if (isCustomer) {
            try {
              final r = await api.get(ApiConstants.getCustomerProfile);
              if (r.statusCode == 200) {
                await CacheHelper.set(
                  key: CacheConstants.userRole,
                  value: 'Customer',
                );
              } else {
                // fallback to manager
                final r2 = await api.get(ApiConstants.getManagerProfile);
                if (r2.statusCode == 200) {
                  await CacheHelper.set(
                    key: CacheConstants.userRole,
                    value: 'Manager',
                  );
                }
              }
            } catch (_) {
              // fallback to manager
              try {
                final r2 = await api.get(ApiConstants.getManagerProfile);
                if (r2.statusCode == 200) {
                  await CacheHelper.set(
                    key: CacheConstants.userRole,
                    value: 'Manager',
                  );
                }
              } catch (_) {}
            }
          } else {
            // attempted manager login: try manager endpoint first
            try {
              final r = await api.get(ApiConstants.getManagerProfile);
              if (r.statusCode == 200) {
                await CacheHelper.set(
                  key: CacheConstants.userRole,
                  value: 'Manager',
                );
              } else {
                final r2 = await api.get(ApiConstants.getCustomerProfile);
                if (r2.statusCode == 200) {
                  await CacheHelper.set(
                    key: CacheConstants.userRole,
                    value: 'Customer',
                  );
                }
              }
            } catch (_) {
              // fallback try customer
              try {
                final r2 = await api.get(ApiConstants.getCustomerProfile);
                if (r2.statusCode == 200) {
                  await CacheHelper.set(
                    key: CacheConstants.userRole,
                    value: 'Customer',
                  );
                }
              } catch (_) {}
            }
          }
        } catch (_) {
          // ignore role detection failures; navigation will fallback later
        }
      }

      emit(LoginSuccess(response));
    } on DioException catch (e) {
      // Handle common HTTP errors with friendly messages.
      if (e.response?.statusCode == 401) {
        emit(
          LoginFailure('There is something wrong with the email or password'),
        );
        return;
      }

      // For other Dio exceptions (network, server, etc.) emit a generic message
      // including available information for debugging.
      final message = e.message ?? 'Network error occurred. Please try again.';
      emit(LoginFailure(message));
    } on TimeoutException catch (_) {
      emit(
        LoginFailure('Request timed out. Check your connection and try again.'),
      );
    } catch (e) {
      // Non-Dio errors: emit their string representation
      emit(LoginFailure(e.toString()));
    }
  }
}
