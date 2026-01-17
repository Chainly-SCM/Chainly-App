import 'package:chainly/Feature/Shared/Nav_bar/nav_item.dart';
import 'package:flutter/material.dart';
import 'package:chainly/core/Theme/app_images.dart' hide AppImages;
import 'package:chainly/Config/routes/app_router.dart';
import 'package:chainly/Config/routes/routes.dart';
import 'package:chainly/core/helpers/exports.dart';

class CustomerNavBar extends StatefulWidget {
  const CustomerNavBar({super.key});

  @override
  State<CustomerNavBar> createState() => _CustomerNavBarState();
}

class _CustomerNavBarState extends State<CustomerNavBar> {
  int _selectedIndex = 0;

  // independent customer routes (define these in routes.dart)
  final List<String> _initialRoutes = [
    Routes.customerHome,
    Routes.customerOrders,
    Routes.customerNotifications,
    Routes.customerProfile,
  ];

  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    4,
    (_) => GlobalKey<NavigatorState>(),
  );

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      final navigator = _navigatorKeys[index].currentState;
      if (navigator != null && navigator.canPop()) {
        navigator.popUntil((route) => route.isFirst);
      } else {
        setState(() => _selectedIndex = index);
      }
    } else {
      setState(() => _selectedIndex = index);
    }
  }

  Widget _buildOffstageNavigator(int index) {
    return Offstage(
      offstage: _selectedIndex != index,
      child: Navigator(
        key: _navigatorKeys[index],
        onGenerateInitialRoutes: (_, initialRoute) {
          return [AppRouter().generateRoute(RouteSettings(name: initialRoute))];
        },
        initialRoute: _initialRoutes[index],
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );
  }

  void _onAiTapped() {
    Navigator.pushNamed(context, Routes.chatBot);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final isFirstRouteInCurrentTab = !await _navigatorKeys[_selectedIndex]
            .currentState!
            .maybePop();
        return isFirstRouteInCurrentTab;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: List.generate(
            _initialRoutes.length,
            (index) => _buildOffstageNavigator(index),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            height: 90,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // background rounded bar
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // left group
                        // left group
                        Row(
                          children: [
                            NavItem(
                              imagePath: AppImages.home,
                              label: "Home",
                              isSelected: _selectedIndex == 0,
                              onTap: () => _onItemTapped(0),
                            ),

                            NavItem(
                              imagePath: AppImages.order,
                              label: "Orders",
                              isSelected: _selectedIndex == 1,
                              onTap: () => _onItemTapped(1),
                            ),
                          ],
                        ),
                        // const SizedBox(width: 20),
                        // right group
                        Row(
                          children: [
                            NavItem(
                              imagePath: AppImages.notificationSvg,
                              label: "Notification",
                              isSelected: _selectedIndex == 2,
                              onTap: () => _onItemTapped(2),
                            ),
                            NavItem(
                              imagePath: AppImages.personSvg,
                              label: "Profile",
                              isSelected: _selectedIndex == 3,
                              onTap: () => _onItemTapped(3),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // center AI button
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: _onAiTapped,
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.iconSelected,
                          shape: BoxShape.circle,
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 5,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image(
                            image: AssetImage(AppImages.ai),
                            width: 30,
                            height: 30,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
