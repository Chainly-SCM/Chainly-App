import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/helpers/exports.dart';
import 'package:chainly/Core/helpers/ui_helpers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:dio/dio.dart';
import 'dart:convert';
import 'package:chainly/Core/di/dependency_injection.dart';
import 'package:chainly/Core/networking/api_service.dart';
import 'package:chainly/Core/networking/api_constants.dart';

/// Helper function to pick an Excel sheet and upload it to Suppliers/import-suppliers.
/// Shows progress and a dialog with the server `message` field.
Future<void> pickAndUploadSuppliers(BuildContext context) async {
  final result = await FilePicker.platform.pickFiles(
    type: FileType.custom,
    allowedExtensions: ['xlsx', 'xls'],
  );

  if (result == null || result.files.isEmpty) return;

  final file = result.files.first;
  final path = file.path;
  if (path == null) return;

  final api = getIt<ApiService>();
  final formData = FormData.fromMap({
    'file': await MultipartFile.fromFile(path, filename: file.name),
  });

  BuildContext? progressDialogContext;
  showDialog(
    context: context,
    useRootNavigator: true,
    barrierDismissible: false,
    builder: (dialogContext) {
      progressDialogContext = dialogContext;
      return centeredCupertinoLoader(size: 50);
    },
  );

  try {
    final resp = await api.postFormData(
      ApiConstants.importSuppliers,
      data: formData,
    );
    // close the progress dialog using its captured context if available
    if (progressDialogContext != null) {
      Navigator.pop(progressDialogContext!);
    } else {
      Navigator.of(context, rootNavigator: true).pop();
    }

    String message = 'Import completed';
    final data = resp.data;
    if (data != null) {
      if (data is Map<String, dynamic>) {
        message = data['message']?.toString() ?? data.toString();
      } else if (data is String) {
        try {
          final parsed = jsonDecode(data);
          if (parsed is Map && parsed['message'] != null) {
            message = parsed['message'].toString();
          } else {
            message = data;
          }
        } catch (_) {
          message = data;
        }
      } else {
        message = data.toString();
      }
    }

    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.white,
        title: Text(
          'Import Result',
          style: AppTextStyles.urbanist16Bold(color: AppColors.primary),
        ),
        content: SingleChildScrollView(
          child: Text(message, style: AppTextStyles.urbanist14Medium()),
        ),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext, rootNavigator: true).pop(),
            child: Text(
              'OK',
              style: AppTextStyles.urbanist14Medium(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  } catch (e) {
    // ensure progress dialog is closed
    if (progressDialogContext != null) {
      Navigator.pop(progressDialogContext!);
    } else {
      Navigator.of(context, rootNavigator: true).pop();
    }
    showDialog(
      context: context,
      useRootNavigator: true,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Import Failed'),
        content: Text(e.toString()),
        actions: [
          TextButton(
            onPressed: () =>
                Navigator.of(dialogContext, rootNavigator: true).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
