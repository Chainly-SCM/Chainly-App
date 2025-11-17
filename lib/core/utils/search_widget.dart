import 'package:chainly/Core/Theme/app_colors.dart';
import 'package:flutter/material.dart';

class SearchBarWidget extends StatelessWidget {
  final String searchOnText;
  final TextEditingController? controller;
  final Function(String)? onSearchChanged;
  const SearchBarWidget({
    super.key,
    required this.searchOnText,
    this.controller,
    this.onSearchChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              cursorColor: AppColors.primary,

              controller: controller,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: searchOnText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
