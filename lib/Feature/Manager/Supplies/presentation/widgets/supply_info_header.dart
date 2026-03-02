import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/Feature/Shared/utils/custom_text_field.dart';
import 'package:flutter/material.dart';

class SupplyInfoHeader extends StatelessWidget {
  final String title;
  final TextEditingController searchCtrl;
  final ValueChanged<String> onSearchChanged;
  final VoidCallback onSortToggle;

  const SupplyInfoHeader({
    super.key,
    required this.title,
    required this.searchCtrl,
    required this.onSearchChanged,
    required this.onSortToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                decoration: const BoxDecoration(
                  color: Color(0xffF2F2F2),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(8),
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: CustomTextFormField(
                controller: searchCtrl,
                hintText: 'Search Suppliers...',
                prefixIcon: AppImages.search,
                onChanged: onSearchChanged,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
