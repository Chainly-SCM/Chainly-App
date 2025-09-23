import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

void showCustomDialog(
  BuildContext context, {
  required String title,
  required String message,
  required bool isSuccess,
  required void Function()? onPressed,
}) {
  var static;
  showDialog(
    context: context,
    builder:
        (context) => AlertDialog(
          backgroundColor: AppColors.white,
          icon:
              isSuccess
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
              onPressed: onPressed,
              child: Text("OK"),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                textStyle: AppTextStyles.linkText,
              ),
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
          child: Text("Cancel"),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: AppTextStyles.linkText,
          ),
        ),
        TextButton(
          onPressed: onConfirm,
          child: Text("OK"),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.primary,
            textStyle: AppTextStyles.linkText,
          ),
        ),
      ],
    ),
  );
}