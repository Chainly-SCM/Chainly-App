import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/error_handling/app_error_type.dart';
import 'package:chainly/core/error_handling/error_parser.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable error widget with full & compact layouts.
///
/// Use the named factory constructors for common scenarios:
/// - [AppErrorWidget.network] — no internet
/// - [AppErrorWidget.server] — server-side failure
/// - [AppErrorWidget.notFound] — 404-style
/// - [AppErrorWidget.fromError] — from a plain error string
/// - [AppErrorWidget.fromDioException] — from a [DioException]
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

  // ───────────────────────── Named Factories ─────────────────────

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

  factory AppErrorWidget.server({VoidCallback? onRetry, bool compact = false}) {
    return AppErrorWidget(
      title: 'Server Error',
      message: 'Something went wrong on our end. Please try again later',
      onRetry: onRetry,
      errorType: AppErrorType.server,
      compact: compact,
    );
  }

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

  /// Build from a plain error string (non-Dio errors).
  factory AppErrorWidget.fromError({
    required String error,
    VoidCallback? onRetry,
    bool compact = false,
  }) {
    final info = ErrorParser.fromErrorString(error);
    return AppErrorWidget(
      title: info.title,
      message: info.message,
      onRetry: onRetry,
      errorType: info.type,
      compact: compact,
    );
  }

  /// Build directly from a [DioException] — uses enum-based type checking.
  factory AppErrorWidget.fromDioException({
    required DioException error,
    VoidCallback? onRetry,
    bool compact = false,
  }) {
    final info = ErrorParser.fromDioException(error);
    return AppErrorWidget(
      title: info.title,
      message: info.message,
      onRetry: onRetry,
      errorType: info.type,
      compact: compact,
    );
  }

  // ───────────────────────── Build ───────────────────────────────

  @override
  Widget build(BuildContext context) {
    return compact ? _buildCompact(context) : _buildFull(context);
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
        color: _backgroundColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: _backgroundColor.withValues(alpha: 0.3)),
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

  // ───────────────────────── Sub-widgets ─────────────────────────

  Widget _buildIcon({double size = 64}) {
    return Container(
      width: size.w,
      height: size.w,
      decoration: BoxDecoration(
        color: _backgroundColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Icon(_icon, color: _iconColor, size: (size * 0.5).w),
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
        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      ),
    );
  }

  // ───────────────────────── Theme Helpers ───────────────────────

  IconData get _icon {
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

  Color get _iconColor {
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

  Color get _backgroundColor {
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
}
