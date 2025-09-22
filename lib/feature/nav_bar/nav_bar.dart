import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/config/routes/app_router.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/nav_bar/nav_item.dart';
import 'package:flutter/material.dart';

class NavBarScreen extends StatefulWidget {
  const NavBarScreen({super.key});

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectedIndex = 0;

  final List<String> _initialRoutes = [
    Routes.home,
    Routes.orders,
    Routes.supplies,
    Routes.suppliers,
    Routes.detection,
  ];

  final List<GlobalKey<NavigatorState>> _navigatorKeys =
      List.generate(5, (_) => GlobalKey<NavigatorState>());

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      final navigator = _navigatorKeys[index].currentState;
      if (navigator != null && navigator.canPop()) {
        navigator.popUntil((route) => route.isFirst);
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
          return [
            AppRouter().generateRoute(RouteSettings(name: initialRoute))
          ];
        },
        initialRoute: _initialRoutes[index],
        onGenerateRoute: AppRouter().generateRoute,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final isFirstRouteInCurrentTab =
            !await _navigatorKeys[_selectedIndex].currentState!.maybePop();
        return isFirstRouteInCurrentTab;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            // شاشات التابات
            ...List.generate(
              _initialRoutes.length,
              (index) => _buildOffstageNavigator(index),
            ),
            // الـ Navigation Bar العائم
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                    NavItem(
                      imagePath: AppImages.supplies,
                      label: "Supplies",
                      isSelected: _selectedIndex == 2,
                      onTap: () => _onItemTapped(2),
                    ),
                    NavItem(
                      imagePath: AppImages.suppliers,
                      label: "Suppliers",
                      isSelected: _selectedIndex == 3,
                      onTap: () => _onItemTapped(3),
                    ),
                    NavItem(
                      imagePath: AppImages.defected,
                      label: "Detection",
                      isSelected: _selectedIndex == 4,
                      onTap: () => _onItemTapped(4),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
