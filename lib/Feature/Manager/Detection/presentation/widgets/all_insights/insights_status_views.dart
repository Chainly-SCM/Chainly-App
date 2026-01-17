import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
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
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 48),
          const SizedBox(height: 16),
          Text(
            'Error fetching reports',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: const Text("Try Again")),
        ],
      ),
    );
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
