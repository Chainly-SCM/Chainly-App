import 'package:flutter/material.dart';

class ImportButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;

  const ImportButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal,
        minimumSize: const Size(double.infinity, 58),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      onPressed: onPressed,
      label: Text(
        buttonText,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
