import 'package:flutter/material.dart';

class InsightsHeader extends StatelessWidget {
  final String date;
  const InsightsHeader({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20),
        ),
        const SizedBox(width: 8),
        const Text(
          "Insights",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        Text(date, style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}
