import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Error types for different error scenarios
enum AppErrorType { network, server, notFound, unauthorized, general }

/// A beautiful, reusable error widget for the entire app
class AppErrorWidget extends StatelessWidget {
  final String? title;
  final String? message;
  final VoidCallback? onRetry;
  final AppErrorType errorType;
  final bool showIcon;
  final bool compact;

  const AppErrorWidget({
    super.key,
    this.title,
    this.message,
    this.onRetry,
    this.errorType = AppErrorType.general,
    this.showIcon = true,
    this.compact = false,
  });

  /// Factory constructor for network errors
  factory AppErrorWidget.network({
    VoidCallback? onRetry,
    bool compact = false,
  }) {
    return AppErrorWidget(
      title: 'No Internet Connection',
      message: 'Please check your connection and try again',
      onRetry: onRetry,
      errorType: AppErrorType.network,
      compact: compact,
    );
  }

  /// Factory constructor for server errors
  factory AppErrorWidget.server({VoidCallback? onRetry, bool compact = false}) {
    return AppErrorWidget(
      title: 'Server Error',
      message: 'Something went wrong on our end. Please try again later',
      onRetry: onRetry,
      errorType: AppErrorType.server,
      compact: compact,
    );
  }

  /// Factory constructor for not found errors
  factory AppErrorWidget.notFound({
    String? message,
    VoidCallback? onRetry,
    bool compact = false,
  }) {
    return AppErrorWidget(
      title: 'Not Found',
      message: message ?? 'The requested data could not be found',
      onRetry: onRetry,
      errorType: AppErrorType.notFound,
      compact: compact,
    );
  }

  /// Factory constructor from raw error message
  factory AppErrorWidget.fromError({
    required String error,
    VoidCallback? onRetry,
    bool compact = false,
  }) {
    final errorInfo = _parseError(error);
    return AppErrorWidget(
      title: errorInfo.title,
      message: errorInfo.message,
      onRetry: onRetry,
      errorType: errorInfo.type,
      compact: compact,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return _buildCompact(context);
    }
    return _buildFull(context);
  }

  Widget _buildFull(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showIcon) ...[_buildIcon(), SizedBox(height: 24.h)],
            Text(
              title ?? 'Something went wrong',
              style: AppTextStyles.fontH3(color: AppColors.black800),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 12.h),
            Text(
              message ?? 'An unexpected error occurred. Please try again.',
              style: AppTextStyles.fontRegular(
                color: AppColors.black400,
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              SizedBox(height: 24.h),
              _buildRetryButton(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCompact(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: _getBackgroundColor().withOpacity(0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: _getBackgroundColor().withOpacity(0.3)),
      ),
      child: Row(
        children: [
          if (showIcon) ...[_buildIcon(size: 32), SizedBox(width: 12.w)],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title ?? 'Something went wrong',
                  style: AppTextStyles.fontTaglineMedium(
                    color: AppColors.black800,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  message ?? 'Please try again',
                  style: AppTextStyles.urbanist12Regular(
                    color: AppColors.black400,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          if (onRetry != null) ...[
            SizedBox(width: 12.w),
            _buildCompactRetryButton(),
          ],
        ],
      ),
    );
  }

  Widget _buildIcon({double size = 64}) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        color: _getBackgroundColor().withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(_getIcon(), color: _getIconColor(), size: (size * 0.5).w),
    );
  }

  Widget _buildRetryButton() {
    return SizedBox(
      width: 160.w,
      height: 48.h,
      child: ElevatedButton(
        onPressed: onRetry,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.refresh_rounded, size: 20.w),
            SizedBox(width: 8.w),
            Text(
              'Try Again',
              style: AppTextStyles.urbanist14Regular(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompactRetryButton() {
    return IconButton(
      onPressed: onRetry,
      icon: Icon(Icons.refresh_rounded, color: AppColors.primary, size: 24.w),
      style: IconButton.styleFrom(
        backgroundColor: AppColors.primary.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
    );
  }

  IconData _getIcon() {
    switch (errorType) {
      case AppErrorType.network:
        return Icons.wifi_off_rounded;
      case AppErrorType.server:
        return Icons.cloud_off_rounded;
      case AppErrorType.notFound:
        return Icons.search_off_rounded;
      case AppErrorType.unauthorized:
        return Icons.lock_outline_rounded;
      case AppErrorType.general:
        return Icons.error_outline_rounded;
    }
  }

  Color _getIconColor() {
    switch (errorType) {
      case AppErrorType.network:
        return Colors.orange;
      case AppErrorType.server:
        return AppColors.insightRed;
      case AppErrorType.notFound:
        return AppColors.black400;
      case AppErrorType.unauthorized:
        return Colors.amber;
      case AppErrorType.general:
        return AppColors.insightRed;
    }
  }

  Color _getBackgroundColor() {
    switch (errorType) {
      case AppErrorType.network:
        return Colors.orange;
      case AppErrorType.server:
        return AppColors.insightRed;
      case AppErrorType.notFound:
        return AppColors.black300;
      case AppErrorType.unauthorized:
        return Colors.amber;
      case AppErrorType.general:
        return AppColors.insightRed;
    }
  }

  static _ErrorInfo _parseError(String error) {
    final lowerError = error.toLowerCase();

    // Network errors
    if (lowerError.contains('socketexception') ||
        lowerError.contains('connection') ||
        lowerError.contains('network') ||
        lowerError.contains('internet') ||
        lowerError.contains('timeout')) {
      return _ErrorInfo(
        title: 'Connection Error',
        message: 'Please check your internet connection and try again',
        type: AppErrorType.network,
      );
    }

    // Server errors
    if (lowerError.contains('500') ||
        lowerError.contains('502') ||
        lowerError.contains('503') ||
        lowerError.contains('server')) {
      return _ErrorInfo(
        title: 'Server Error',
        message: 'Our servers are having issues. Please try again later',
        type: AppErrorType.server,
      );
    }

    // Not found errors
    if (lowerError.contains('404') || lowerError.contains('not found')) {
      return _ErrorInfo(
        title: 'Not Found',
        message: 'The requested data could not be found',
        type: AppErrorType.notFound,
      );
    }

    // Unauthorized errors
    if (lowerError.contains('401') ||
        lowerError.contains('403') ||
        lowerError.contains('unauthorized') ||
        lowerError.contains('forbidden')) {
      return _ErrorInfo(
        title: 'Access Denied',
        message: 'You don\'t have permission to access this resource',
        type: AppErrorType.unauthorized,
      );
    }

    // Type errors (common in Flutter)
    if (lowerError.contains('type') &&
        lowerError.contains('is not a subtype')) {
      return _ErrorInfo(
        title: 'Data Error',
        message: 'There was an issue processing the data. Please try again',
        type: AppErrorType.server,
      );
    }

    // General fallback
    return _ErrorInfo(
      title: 'Oops! Something went wrong',
      message: 'An unexpected error occurred. Please try again',
      type: AppErrorType.general,
    );
  }
}

class _ErrorInfo {
  final String title;
  final String message;
  final AppErrorType type;

  _ErrorInfo({required this.title, required this.message, required this.type});
}

/// Extension to easily show error snackbars
extension ErrorSnackBar on BuildContext {
  void showErrorSnackBar(String message, {VoidCallback? onRetry}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.error_outline, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(message, style: const TextStyle(color: Colors.white)),
            ),
            if (onRetry != null)
              TextButton(
                onPressed: () {
                  ScaffoldMessenger.of(this).hideCurrentSnackBar();
                  onRetry();
                },
                child: const Text(
                  'Retry',
                  style: TextStyle(color: Colors.white),
                ),
              ),
          ],
        ),
        backgroundColor: AppColors.insightRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 4),
      ),
    );
  }
}
