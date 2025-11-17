import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/networking/api_error.dart';
import 'package:chainly/Core/networking/api_exceptions.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_request_model.dart';
import 'package:chainly/Feature/Shared/Auth/data/models/Signup/sign_up_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class LogoutRepo {
  final ApiService apiService;
  final TokenStorage tokenStorage;

  LogoutRepo(this.apiService, this.tokenStorage);
  Future<void> logout(BuildContext context) async {
   final token = await tokenStorage.getToken();

    try {
      await apiService.post(
        ApiConstants.logout,
        data: {'token': token},
      );
    } catch (e) {
      rethrow;
    }

    await tokenStorage.clearToken();

    Navigator.pushNamedAndRemoveUntil(
      context,
      Routes.login,
      (route) => false,
    );

  }
  }
