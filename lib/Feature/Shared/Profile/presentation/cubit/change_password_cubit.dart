import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:chainly/Feature/Shared/Profile/data/repositories/profile_repository.dart';

part 'change_password_state.dart';

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  final ProfileRepository repository;

  ChangePasswordCubit(this.repository) : super(ChangePasswordInitial());

  Future<void> changePassword({
    required String email,
    required String currentPassword,
    required String newPassword,
    required String newPasswordConfirm,
  }) async {
    emit(ChangePasswordLoading());
    try {
      await repository.changePassword(
        email: email,
        currentPassword: currentPassword,
        newPassword: newPassword,
        newPasswordConfirm: newPasswordConfirm,
      );
      emit(ChangePasswordSuccess());
    } on DioException catch (e) {
      // Prefer an explicit server-provided message when available.
      // Responses may be Map, List, or plain String. Handle common shapes.
      String message;
      final respData = e.response?.data;

      String extractFrom(dynamic d) {
        try {
          if (d == null) return '';
          if (d is String && d.trim().isNotEmpty) return d;
          if (d is Map) {
            // Common keys
            if (d['message'] != null) return d['message'].toString();
            if (d['error'] != null) return d['error'].toString();
            if (d['detail'] != null) return d['detail'].toString();
            // Some APIs return { errors: [...] }
            if (d['errors'] != null) return extractFrom(d['errors']);
            // Fallback to first string value or nested message
            for (final v in d.values) {
              if (v is String && v.isNotEmpty) return v;
              if (v is Map && v['message'] != null) {
                return v['message'].toString();
              }
            }
          }
          if (d is List && d.isNotEmpty) {
            final first = d.first;
            if (first is String) return first;
            if (first is Map) {
              // often [{"code":"...","description":"..."}]
              if (first['description'] != null) {
                return first['description'].toString();
              }
              if (first['message'] != null) return first['message'].toString();
              if (first['error'] != null) return first['error'].toString();
            }
            // If list of strings
            final strings = d.whereType<String>().toList();
            if (strings.isNotEmpty) return strings.join('; ');
          }
        } catch (_) {}
        return '';
      }

      final candidate = extractFrom(respData);
      // Try to extract field-level errors (common API shape: [{code, description}])
      final Map<String, String> fieldErrors = {};
      try {
        if (respData is List) {
          for (final item in respData) {
            if (item is Map) {
              final code = item['code']?.toString();
              final desc =
                  item['description']?.toString() ??
                  item['message']?.toString();
              if (code != null && desc != null) {
                String fieldName;
                final lc = code.toLowerCase();
                if (lc.contains('password') && lc.contains('mismatch')) {
                  fieldName = 'currentPassword';
                } else if (lc.contains('confirm') ||
                    lc.contains('confirmation')) {
                  fieldName = 'newPasswordConfirm';
                } else if (lc.contains('new') && lc.contains('password')) {
                  fieldName = 'newPassword';
                } else {
                  fieldName = 'general';
                }
                fieldErrors[fieldName] = desc;
              }
            }
          }
        }
      } catch (_) {}

      if (candidate.isNotEmpty) {
        message = candidate;
      } else {
        message = e.message?.toString() ?? 'Something went wrong';
      }

      emit(
        ChangePasswordError(
          message,
          fieldErrors: fieldErrors.isNotEmpty ? fieldErrors : null,
        ),
      );
    } catch (e) {
      // Try to extract a friendly message from thrown Exceptions that include JSON or "Exception: ..."
      String fallback = e.toString();
      try {
        final s = e.toString();
        final start = s.indexOf('{');
        final end = s.lastIndexOf('}');
        if (start != -1 && end != -1 && end > start) {
          final jsonStr = s.substring(start, end + 1);
          final parsed = jsonDecode(jsonStr);
          if (parsed is Map && parsed['message'] != null) {
            fallback = parsed['message'].toString();
          }
        } else {
          fallback = s.replaceFirst('Exception: ', '');
        }
      } catch (_) {}
      emit(ChangePasswordError(fallback));
    }
  }
}
