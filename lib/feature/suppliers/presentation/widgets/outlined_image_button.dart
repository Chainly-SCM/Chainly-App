import 'package:flutter/material.dart';

class OutlinedImageButton extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback? onPressed;

  const OutlinedImageButton({
    super.key,
    required this.imagePath,
    required this.label,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0xFFDAF1EE),
        side: const BorderSide(color: Colors.teal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed ?? () => debugPrint("$label tapped"),
      icon: Image.asset(imagePath, height: 20, width: 20, fit: BoxFit.contain),
      label: Text(label, style: const TextStyle(color: Colors.teal)),
    );
  }
}
