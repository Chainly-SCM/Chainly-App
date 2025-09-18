import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';

class AddButtonsRow extends StatelessWidget {
  const AddButtonsRow({super.key});

  void _onPressed(String label) {
    debugPrint("$label tapped");
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      children: [
        _buildButton(AppImages.Facility, "Add Facility"),
        _buildButton(AppImages.sector, "Add Sector"),
      ],
    );
  }

  Widget _buildButton(String imagePath, String label) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0xFFDAF1EE),
        side: const BorderSide(color: Colors.teal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: () => _onPressed(label),
      icon: Image.asset(imagePath, height: 20, width: 20),
      label: Text(label, style: const TextStyle(color: Colors.teal)),
    );
  }
}
