import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBackScreenWithSearch extends StatefulWidget {
  final String title;
  final String searchHintText;
  final TextEditingController searchController;
  final Function(String) onSearchChanged;
  final VoidCallback? onBackTap;

  const CustomBackScreenWithSearch({
    super.key,
    required this.title,
    required this.searchHintText,
    required this.searchController,
    required this.onSearchChanged,
    this.onBackTap,
  });

  @override
  State<CustomBackScreenWithSearch> createState() =>
      _CustomBackScreenWithSearchState();
}

class _CustomBackScreenWithSearchState
    extends State<CustomBackScreenWithSearch> {
  bool _isSearching = false;

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        widget.searchController.clear();
        widget.onSearchChanged('');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstChild: _buildTitleView(context),
      secondChild: _buildSearchView(context),
      crossFadeState: _isSearching
          ? CrossFadeState.showSecond
          : CrossFadeState.showFirst,
      duration: const Duration(milliseconds: 300),
      firstCurve: Curves.easeInOut,
      secondCurve: Curves.easeInOut,
    );
  }

  Widget _buildTitleView(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: widget.onBackTap ?? () => Navigator.pop(context),
          icon: Container(
            decoration: BoxDecoration(
              color: AppColors.black50,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            widget.title,
            style: AppTextStyles.body1(),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        GestureDetector(
          onTap: _toggleSearch,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.black50,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(8),
            child: SvgPicture.asset(AppImages.searchSVG, height: 20, width: 20),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchView(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: AppColors.black50,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: _toggleSearch,
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: widget.searchController,
              onChanged: widget.onSearchChanged,
              autofocus: true,
              cursorColor: AppColors.primary,
              style: AppTextStyles.body3(),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: widget.searchHintText,
                hintStyle: AppTextStyles.body3(),
                // contentPadding: const EdgeInsets.only(bottom: 8),
              ),
            ),
          ),
          if (widget.searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                widget.searchController.clear();
                widget.onSearchChanged('');
              },
              child: const Icon(Icons.close, color: Colors.grey, size: 20),
            ),
        ],
      ),
    );
  }
}
