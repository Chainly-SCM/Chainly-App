import 'package:flutter/material.dart';

class SuppliesTableHeaderWidget extends StatelessWidget {
  const SuppliesTableHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supply",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.black38,
          ),
        ),
        Row(
          children: [
            Text(
              "Carbon Footprint",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14,
                color: Colors.black38,
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.swap_vert, size: 16, color: Colors.black38),
          ],
        ),
      ],
    );
  }
}
