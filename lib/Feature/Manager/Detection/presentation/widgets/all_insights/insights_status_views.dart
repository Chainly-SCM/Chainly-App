import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:chainly/core/error_handling/error_handling.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InsightsLoadingView extends StatelessWidget {
  const InsightsLoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CupertinoActivityIndicator(color: AppColors.primary),
    );
  }
}

class InsightsErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const InsightsErrorView({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return AppErrorWidget.fromError(error: message, onRetry: onRetry);
  }
}

class InsightsEmptyView extends StatelessWidget {
  const InsightsEmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "No insights available",
        style: AppTextStyles.urbanist18Medium(color: Colors.grey),
      ),
    );
  }
}
