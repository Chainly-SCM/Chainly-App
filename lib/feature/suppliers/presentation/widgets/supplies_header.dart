import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';

class SuppliesHeader extends StatelessWidget {
  const SuppliesHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          AppImages.supplies,
          height: 20,
          width: 20,
          color: Colors.black38,
        ),
        const SizedBox(width: 8),
        const Text(
          'Supplies & Carbon Footprint',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 14,
            color: Colors.black38,
          ),
        ),
      ],
    );
  }
}
