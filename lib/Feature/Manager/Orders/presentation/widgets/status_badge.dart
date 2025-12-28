import 'package:flutter/material.dart';

class StatusBadge extends StatelessWidget {
  final String status;
  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case "Delivered":
        bgColor = const Color(0xFFDAF1EE);
        textColor = const Color(0xFF0D7C66);
        break;
      case "Pending":
        bgColor = const Color(0xFFCBC9FF);
        textColor = const Color(0xFF5B4FC7);
        break;
      case "InTransit":
        bgColor = const Color(0xFFD6EFF9);
        textColor = const Color(0xFF1E88A8);
        break;
      case "Cancelled":
        bgColor = const Color(0xFFFFC6C6);
        textColor = const Color(0xFFD32F2F);
        break;
      default:
        bgColor = Colors.grey.shade300;
        textColor = Colors.black;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status,
        style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
      ),
    );
  }
}
