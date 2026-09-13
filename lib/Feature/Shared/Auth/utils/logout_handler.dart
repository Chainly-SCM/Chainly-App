import 'package:chainly/core/config/token_storage.dart';
import 'package:chainly/core/config/cache/cache_const.dart';
import 'package:chainly/core/config/cache/cache_helper.dart';
import 'package:chainly/core/helpers/exports.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart';
import 'package:chainly/Feature/Shared/Auth/data/Repositiorys/logout_repo.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:flutter/cupertino.dart';
import 'package:dio/dio.dart';

/// Clears the locally cached role/user info so the next login flow asks
/// the user to pick "Manager" or "Customer" again instead of silently
/// reusing whatever was selected on a previous session.
Future<void> _clearSessionCache() async {
  try {
    await CacheHelper.delete(key: CacheConstants.userRole);
    await CacheHelper.delete(key: CacheConstants.userName);
    await CacheHelper.delete(key: CacheConstants.userProfile);
  } catch (_) {}
}

/// Performs a logout flow: asks for confirmation, shows a loading
/// indicator, calls the logout repository, and shows errors when needed.
Future<void> handleLogout(BuildContext context) async {
  final confirm = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.white,
      title: Text('Logout', style: AppTextStyles.urbanist18Bold()),
      content: Text(
        'Are you sure you want to log out?',
        style: AppTextStyles.urbanist16Regular(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text('Cancel', style: AppTextStyles.urbanist16Regular()),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(
            'OK',
            style: AppTextStyles.urbanist16Regular(color: AppColors.primary),
          ),
        ),
      ],
    ),
  );

  if (confirm != true) return;

  // Show loading dialog
  showDialog(
    context: context,
    barrierDismissible: false,
    useRootNavigator: true,
    builder: (_) => const Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: Center(child: CupertinoActivityIndicator()),
    ),
  );

  await Future.delayed(const Duration(milliseconds: 50));

  final logoutRepo = LogoutRepo(getIt<ApiService>(), getIt<TokenStorage>());

  try {
    await logoutRepo.logout();
    await _clearSessionCache();

    // close loading dialog
    try {
      Navigator.of(context, rootNavigator: true).pop();
    } catch (_) {}

    // navigate to login (root navigator), clearing stack
    Navigator.of(
      context,
      rootNavigator: true,
    ).pushNamedAndRemoveUntil(Routes.login, (route) => false);

    return;
  } on DioException catch (e) {
    try {
      Navigator.of(context, rootNavigator: true).pop();
    } catch (_) {}

    String extract(dynamic d) {
      try {
        if (d == null) return '';
        if (d is String && d.trim().isNotEmpty) return d;
        if (d is Map) {
          if (d['message'] != null) return d['message'].toString();
          if (d['error'] != null) return d['error'].toString();
          if (d['detail'] != null) return d['detail'].toString();
          if (d['errors'] != null) return extract(d['errors']);
          for (final v in d.values) {
            if (v is String && v.isNotEmpty) return v;
            if (v is Map && v['message'] != null) {
              return v['message'].toString();
            }
          }
        }
        if (d is List && d.isNotEmpty) {
          final first = d.first;
          if (first is Map) {
            if (first['description'] != null) {
              return first['description'].toString();
            }
            if (first['message'] != null) return first['message'].toString();
          }
          final strings = d.whereType<String>().toList();
          if (strings.isNotEmpty) return strings.join('; ');
        }
      } catch (_) {}
      return '';
    }

    final msg = extract(e.response?.data).isNotEmpty
        ? extract(e.response?.data)
        : (e.message ?? 'Logout failed');

    // Treat 'Token is invalid' as successful logout (token already gone on server)
    if (msg.toLowerCase().contains('token is invalid') ||
        (e.response?.statusCode != null && e.response!.statusCode == 400)) {
      // ensure tokens cleared locally
      try {
        await getIt<TokenStorage>().clearToken();
      } catch (_) {}
      await _clearSessionCache();

      Navigator.of(
        context,
        rootNavigator: true,
      ).pushNamedAndRemoveUntil(Routes.login, (route) => false);
      return;
    }

    showCustomDialog(
      context,
      title: 'Error',
      message: msg,
      autoPopDialog: true,

      isSuccess: false,
      onPressed: () => Navigator.pop(context),
    );
  } catch (e) {
    try {
      Navigator.of(context, rootNavigator: true).pop();
    } catch (_) {}
    showCustomDialog(
      context,
      title: 'Error',
      autoPopDialog: true,

      message: e.toString(),
      isSuccess: false,
      onPressed: () => Navigator.pop(context),
    );
  }
}
