import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  Widget _buildCircleIcon(String imagePath, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: const Color(0xffF0F0F0),
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          imagePath,
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (ctx) => Row(
        children: [
          _buildCircleIcon(
            AppImages.name,
            onTap: () {
              Navigator.pushNamed(context, Routes.profileScreen);
            },
          ),
          const Spacer(),
          _buildCircleIcon(AppImages.notification),
          const SizedBox(width: 8),
          _buildCircleIcon(
            AppImages.drawer,
            onTap: () {
              Scaffold.of(ctx).openEndDrawer();
            },
          ),
        ],
      ),
    );
  }
}
