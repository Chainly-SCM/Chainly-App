import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/utils/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.black50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            SvgPicture.asset(AppImages.searchSVG, height: 20, width: 20),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                cursorColor: AppColors.primary,

                controller: controller,
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: searchOnText,
                  hintStyle: AppTextStyles.body3(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
