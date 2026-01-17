import 'package:chainly/Feature/Manager/Orders/presentation/widgets/info_field.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';
import 'package:flutter/material.dart';

class CustomTile extends StatelessWidget {
  const CustomTile({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xffF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Theme(
        data: ThemeData().copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          collapsedIconColor: Colors.black,
          iconColor: Colors.black,
          title: Row(
            children: [
              Image.asset(
                AppImages.sheet,
                height: 20,
                width: 20,
                color: AppColors.darkGrey,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTextStyles.body3Medium(color: AppColors.black600),
              ),
            ],
          ),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoField(text: "The file must be an Excel file (xlsx/xls)."),
                  verticalSpace(8),
                  InfoField(
                    text:
                        "Required columns (order is important):\nOrderId  \nCode  \nPhone  \nEmail",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
