import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/core/config/routes/app_router.dart';
import 'package:chainly/core/config/routes/routes.dart';
import 'package:chainly/Feature/Shared/Nav_bar/nav_item.dart';
import 'package:flutter/material.dart';

class ManagerNavBar extends StatefulWidget {
  const ManagerNavBar({super.key});

  @override
  State<ManagerNavBar> createState() => _ManagerNavBarState();
}

class _ManagerNavBarState extends State<ManagerNavBar> {
  int _selectedIndex = 0;

  // Lazily create navigators to avoid building heavy screens (e.g., Detection)
  // until the user actually opens the tab. This prevents init logic from
  // running offstage and reduces chances of native crashes on cold start.
  final List<Widget?> _tabNavigators = List<Widget?>.filled(5, null);

  final List<String> _initialRoutes = [
    Routes.home,
    Routes.orders,
    Routes.supplies,
    Routes.suppliers,
    Routes.detection,
  ];

  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );

  void _onItemTapped(int index) {
    if (_selectedIndex == index) {
      // Pop to first route of the current tab if already selected
      final navigator = _navigatorKeys[index].currentState;
      if (navigator != null && navigator.canPop()) {
        navigator.popUntil((route) => route.isFirst);
      } else {
        // If we can't pop (i.e., we're at the root), rebuild the navigator
        setState(() {
          // This will trigger a rebuild of the current tab
          _selectedIndex = index;
        });
      }
    } else {
      setState(() => _selectedIndex = index);
    }
  }

  Widget _buildNavigator(int index) {
    // Lazily instantiate the navigator for this tab
    _tabNavigators[index] ??= Navigator(
      key: _navigatorKeys[index],
      onGenerateInitialRoutes: (_, initialRoute) {
        return [AppRouter().generateRoute(RouteSettings(name: initialRoute))];
      },
      initialRoute: _initialRoutes[index],
      onGenerateRoute: AppRouter().generateRoute,
    );
    return _tabNavigators[index]!;
  }

  Widget _buildOffstageNavigator(int index) {
    // Keep non-selected tabs unbuilt until first open for true lazy loading.
    if (_selectedIndex != index && _tabNavigators[index] == null) {
      return const SizedBox.shrink();
    }

    return Offstage(
      offstage: _selectedIndex != index,
      child: _buildNavigator(index),
    );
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 3),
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
      ),
    );
  }
}
