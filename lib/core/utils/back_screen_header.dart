import 'package:chainly/Core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class BackScreenHeader extends StatelessWidget {
  final String text;
  final String? iconPath;
  final Function()? ontap;
  const BackScreenHeader(
    BuildContext context, {
    super.key,
    required this.text,
    this.iconPath,
    this.ontap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: AppTextStyles.urbanist20Regular(
            color: Colors.black,
            fontSize: 20,
          ),
        ),

        if (iconPath != null && ontap != null) ...[
          const Spacer(),
          GestureDetector(
            onTap: ontap,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(8),
              child: InkWell(
                onTap: ontap,
                child: Image.asset(
                  iconPath!,
                  width: 20,
                  height: 20,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
