import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:chainly/Core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

void showCustomDialog(
  BuildContext context, {
  required String title,
  required String message,
  required bool isSuccess,
  required void Function()? onPressed,
  // If true, the dialog will be popped automatically before calling `onPressed`.
  // Use this when `onPressed` performs navigation that should happen after the
  // dialog is dismissed (for example pushing a new route).
  bool autoPopDialog = false,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.white,
      icon: isSuccess
          ? Icon(Icons.check_circle, color: AppColors.green, size: 30)
          : Icon(Icons.error, color: AppColors.red, size: 30),
      title: Text(
        title,
        style: AppTextStyles.Title.copyWith(
          fontSize: 18,
          color: isSuccess ? AppColors.green : AppColors.red,
        ),
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: autoPopDialog
              ? () {
                  // Close the dialog first using the dialog's context
                  Navigator.pop(context);
                  // Then execute the provided callback (which typically navigates)
                  if (onPressed != null) onPressed();
                }
              : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: AppTextStyles.linkText,
          ),
          child: Text("OK"),
        ),
      ],
    ),
  );
}

void showConfirmationDialog({
  required BuildContext context,
  required String title,
  required String content,
  required VoidCallback onConfirm,
}) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.white,
      title: Text(
        title,
        style: AppTextStyles.Title.copyWith(
          fontSize: 18,
          color: AppColors.black,
        ),
      ),
      content: Text(content),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: AppTextStyles.linkText,
          ),
          child: Text("Cancel"),
        ),
        TextButton(
          onPressed: onConfirm,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: AppTextStyles.linkText,
          ),
          child: Text("OK"),
        ),
      ],
    ),
  );
}
