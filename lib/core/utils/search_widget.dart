import 'package:chainly/core/Theme/app_colors.dart';
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final String SearchOnText;
  final TextEditingController? controller;
  final Function(String)? onSearchChanged;
  const SearchBarWidget({super.key, required this.SearchOnText, this.controller, this.onSearchChanged});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSearchChanged != null ? () => onSearchChanged!("") : null,
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.textFieldBackground,
          borderRadius: BorderRadius.circular(14),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            const Icon(Icons.search, color: Colors.grey, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: TextEditingController(),
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: SearchOnText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
