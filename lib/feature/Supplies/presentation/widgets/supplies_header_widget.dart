import 'package:flutter/material.dart';

class SuppliesHeaderWidget extends StatelessWidget {
  const SuppliesHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Supplies",
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.grey.shade800,
      ),
    );
  }
}
