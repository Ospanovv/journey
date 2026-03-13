import 'package:flutter/material.dart';

import 'explore_screen.dart';
import 'home_screen.dart';
import 'planner_screen.dart';
import 'profile_screen.dart';
import 'saved_screen.dart';
import '../constants/app_colors.dart';
import '../widgets/custom_bottom_nav.dart';

class AppShellScreen extends StatefulWidget {
  const AppShellScreen({super.key});

  @override
  State<AppShellScreen> createState() => _AppShellScreenState();
}

class _AppShellScreenState extends State<AppShellScreen> {
  int _index = 0;

  List<BottomNavItem> get _items => const <BottomNavItem>[
    BottomNavItem(
      label: 'Басты',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    BottomNavItem(
      label: 'Зерттеу',
      icon: Icons.explore_outlined,
      activeIcon: Icons.explore,
    ),
    BottomNavItem(
      label: 'Жоспар',
      icon: Icons.calendar_month_outlined,
      activeIcon: Icons.calendar_month,
    ),
    BottomNavItem(
      label: 'Сақталған',
      icon: Icons.favorite_border,
      activeIcon: Icons.favorite,
    ),
    BottomNavItem(
      label: 'Профиль',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];

  void _openPlace(String placeId) {
    Navigator.of(context).pushNamed('/place', arguments: placeId);
  }

  void _logout() {
    Navigator.of(context).pushNamedAndRemoveUntil('/login', (route) => false);
  }

  void _openNotifications() {
    Navigator.of(context).pushNamed('/notifications');
  }

  void _openAiChat() {
    Navigator.of(context).pushNamed('/ai-chat');
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomeScreen(
        onOpenPlace: _openPlace,
        onOpenExplore: () => setState(() => _index = 1),
        onOpenPlanner: () => setState(() => _index = 2),
        onOpenNotifications: _openNotifications,
        onOpenAiChat: _openAiChat,
      ),
      ExploreScreen(onOpenPlace: _openPlace),
      const PlannerScreen(),
      SavedScreen(onOpenPlace: _openPlace),
      ProfileScreen(onLogout: _logout),
    ];

    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: Stack(
        children: <Widget>[
          Padding(
            padding: EdgeInsets.only(bottom: 78 + bottomInset),
            child: IndexedStack(index: _index, children: pages),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DecoratedBox(
              decoration: const BoxDecoration(color: AppColors.white),
              child: SafeArea(
                top: false,
                child: CustomBottomNav(
                  items: _items,
                  currentIndex: _index,
                  onTap: (value) => setState(() => _index = value),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
