import 'package:flutter/material.dart';

class SupplyInfoHeader extends StatelessWidget {
  final String title;

  const SupplyInfoHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: const BoxDecoration(
              color: Color(0xffF2F2F2),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title.length > 20 ? '${title.substring(0, 20)}...' : title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: const BoxDecoration(
              color: Color(0xffF2F2F2),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.search, color: Colors.black, size: 22),
          ),
        ),
      ],
    );
  }
}
