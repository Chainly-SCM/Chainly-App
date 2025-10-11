import 'package:chainly/core/Theme/app_images.dart';
import 'package:chainly/config/routes/routes.dart';
import 'package:chainly/feature/nav_bar/nav_item.dart';
import 'package:chainly/feature/home/presentation/screens/home_screen.dart';
import 'package:chainly/feature/Orders/presentation/screens/orders_screen.dart';
import 'package:chainly/feature/Supplies/presentation/screens/supplies_screen.dart';
import 'package:chainly/feature/Suppliers/presentation/screens/suppliers_screen.dart';
import 'package:chainly/feature/Detection/presentation/screens/detection_screen.dart';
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

  final List<GlobalKey<NavigatorState>> _navigatorKeys = List.generate(
    5,
    (_) => GlobalKey<NavigatorState>(),
  );

  @override
  void initState() {
    super.initState();
    // Reset to home tab when NavBar is initialized
    _selectedIndex = 0;
  }

  @override
  void dispose() {
    super.dispose();
  }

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

  Widget _buildOffstageNavigator(int index) {
    return Offstage(
      offstage: _selectedIndex != index,
      child: Navigator(
        key: _navigatorKeys[index],
        onGenerateInitialRoutes: (_, initialRoute) {
          return [_generateSimpleRoute(initialRoute)];
        },
        initialRoute: _initialRoutes[index],
        onGenerateRoute: (settings) => _generateSimpleRoute(settings.name),
      ),
    );
  }

  // Simple route generator that doesn't create duplicate BlocProviders
  Route<dynamic> _generateSimpleRoute(String? routeName) {
    switch (routeName) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case Routes.orders:
        return MaterialPageRoute(builder: (_) => OrdersScreen());
      case Routes.supplies:
        return MaterialPageRoute(builder: (_) => const SuppliesScreen());
      case Routes.suppliers:
        return MaterialPageRoute(builder: (_) => SuppliersScreen());
      case Routes.detection:
        return MaterialPageRoute(builder: (_) => DetectionScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: Text('Screen Not Found')),
            body: Center(child: Text('Screen for $routeName not found')),
          ),
        );
    }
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
