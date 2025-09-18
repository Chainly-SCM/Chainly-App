import 'package:flutter/material.dart';

class HeaderRow extends StatelessWidget {
  const HeaderRow({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Supplier",
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 15,
            color: Colors.black38,
          ),
        ),
        Row(
          children: [
            Text(
              "Distance",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 15,
                color: Colors.black38,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.swap_vert, size: 18, color: Colors.black38),
          ],
        ),
      ],
    );
  }
}
