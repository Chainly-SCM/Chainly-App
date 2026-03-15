import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Small helper that returns a centered CupertinoActivityIndicator with the
/// app primary color.
Widget centeredCupertinoLoader({Color? color, double size = 30}) {
  return Center(
    child: SizedBox(
      width: size,
      height: size,
      child: CupertinoActivityIndicator(
        color: color ?? AppColors.primary,
        radius: size / 2,
      ),
    ),
  );
}

/// Build status badge
Widget buildStatusBadge(
  String status, {
  bool isActive = true,
  int fontSize = 12,
}) {
  final Map<String, Color> colors = isActive
      ? _statusToColors(status)
      : {'bg': Colors.grey.shade200, 'text': Colors.black};

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: colors['bg'],
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      status,
      style: AppTextStyles.fontTagline(
        fontSize: fontSize.toDouble(),
        color: (colors['text'] ?? Colors.black).withValues(alpha: 0.95),
      ),
    ),
  );
}

Map<String, Color> _statusToColors(String status) {
  switch (status.toLowerCase()) {
    case 'delivered':
      return {'bg': Color(0xFFDAF1EE), 'text': AppColors.black800};
    case 'cancelled':
      return {'bg': Color(0xffFFC6C6), 'text': AppColors.black800};
    case 'pending':
      return {'bg': Color(0xFFFFC297), 'text': AppColors.black800};
    case 'intransit':
      return {'bg': const Color(0xFFD6EFF9), 'text': AppColors.black800};
    case 'shipped':
      return {'bg': const Color(0xFFFFEEBB), 'text': AppColors.black800};
    default:
      return {'bg': Colors.grey.shade200, 'text': AppColors.black800};
  }
}


