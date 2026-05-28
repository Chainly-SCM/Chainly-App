import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/Theme/app_text_styles.dart';
import 'package:chainly/core/helpers/spcaing.dart';

import 'package:flutter/material.dart';

class CustomEndDrawer extends StatelessWidget {
  const CustomEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.white,
      elevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppColors.turquoise200),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Row(
                children: [
                  Icon(
                    Icons.more_horiz,
                    size: 25,
                    color: AppColors.turquoise500,
                  ),
                  verticalSpace(25),
                  Text(
                    "More",
                    style: AppTextStyles.body1Medium(
                      color: AppColors.turquoise500,
                    ),
                  ),
                ],
              ),
            ),
          ),

          _drawerItem(
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.chatBot);
            },
            iconPath: AppImages.chatbot,
            title: 'Chatbot',
          ),

          Divider(
            color: AppColors.black200,
            thickness: 1,
            indent: 0,
            endIndent: 100,
          ),
          _drawerItem(
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.codeScanner);
            },
            iconPath: AppImages.scanner,
            title: 'Scanner',
          ),

          Divider(
            color: AppColors.black200,
            thickness: 1,
            indent: 0,
            endIndent: 100,
          ),
          _drawerItem(
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.insights_at_drawer);
            },
            iconPath: AppImages.insights,
            title: 'Insights',
          ),
          Divider(
            color: AppColors.black200,
            thickness: 1,
            indent: 0,
            endIndent: 100,
          ),
          _drawerItem(
            iconPath: AppImages.productionLine,
            title: "Production Lines",
          ),
          //const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerItem({
    required String iconPath,
    required String title,
    void Function()? onTap,
  }) {
    return ListTile(
      leading: Image.asset(iconPath, width: 24, height: 24),
      title: Text(
        title,
        style: AppTextStyles.body3Medium(color: AppColors.black600),
      ),
      onTap: onTap,
    );
  }
}
