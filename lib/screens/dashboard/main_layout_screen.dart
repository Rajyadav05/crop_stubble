import 'package:flutter/material.dart';
import '../../widgets/dashboard/floating_bottom_nav.dart';
import 'dashboard_screen.dart';
import '../listings/my_listings_screen.dart';
import '../logistics/logistics_dashboard_screen.dart';
import '../payments/earnings_dashboard_screen.dart';
import '../profile/profile_screen.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> {
  int _currentIndex = 0;

  // Pages are created once and reused to prevent unnecessary rebuilds
  final List<Widget> _pages = const [
    DashboardScreen(),
    MyListingsScreen(),
    LogisticsDashboardScreen(),
    EarningsDashboardScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _pages,
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: FloatingBottomNav(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
