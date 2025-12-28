import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/Config/token_storage.dart';
import 'package:chainly/Config/cache/cache_helper.dart';
import 'package:chainly/core/Theme/app_colors.dart';
import 'package:chainly/Feature/Shared/Auth/utils/logout_handler.dart';
import 'package:gap/gap.dart';
import 'package:chainly/core/helpers/show_custom_dialog.dart'
    as ShowCustomDialog;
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
          // 🔹 Header
          const DrawerHeader(
            decoration: BoxDecoration(color: Color(0xffD9F0EB)),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Text(
                "More",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          // _drawerItem(
          //   Icons.smart_toy_outlined,
          //   "Chatbot",
          //   onTap: () {
          //     Navigator.pop(context);
          //     Navigator.pushNamed(context, Routes.chatBot);
          //   },
          // ),
          _drawerItem(
            Icons.qr_code_scanner,
            "Scanner",
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.codeScanner);
            },
          ),
          _drawerItem(
            Icons.analytics_outlined,
            "Insights",
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, Routes.insights);
            },
          ),

          const Spacer(),

          _drawerItem(
            Icons.logout,
            "Logout",
            onTap: () {
              handleLogout(context);
            },
          ),
          const Gap(20),
          //const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, {VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.teal),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
    );
  }
}
