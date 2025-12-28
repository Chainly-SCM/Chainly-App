import 'package:chainly/Core/Theme/app_colors.dart';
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
Widget buildStatusBadge(String status) {
  final Map<String, Color> colors = _statusToColors(status);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: colors['bg'],
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      status,
      style: AppTextStyles.fontTagline(
        color: (colors['text'] ?? Colors.black).withOpacity(0.95),
      ),
    ),
  );
}

Map<String, Color> _statusToColors(String status) {
  switch (status.toLowerCase()) {
    case 'delivered':
      return {'bg': Colors.green.shade100, 'text': Colors.green.shade700};
    case 'cancelled':
      return {'bg': Colors.red.shade100, 'text': Colors.red.shade700};
    case 'pending':
      return {'bg': Colors.purple.shade100, 'text': Colors.purple.shade700};
    case 'intransit':
    case 'in_transit':
      // UI color like your design (light mint background + teal text)
      return {'bg': const Color(0xFFD6EFF9), 'text': const Color(0xFF2CA5A9)};
    default:
      return {'bg': Colors.grey.shade200, 'text': Colors.black};
  }
}
