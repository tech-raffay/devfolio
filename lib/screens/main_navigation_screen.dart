import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/app_brand.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

/// The Week 5 navigation shell keeps the three main screens in one place.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    required this.isDarkMode,
    required this.onThemeToggle,
    super.key,
  });

  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      const HomeScreen(),
      const ProfileScreen(),
      SettingsScreen(
        isDarkMode: widget.isDarkMode,
        onThemeToggle: widget.onThemeToggle,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 76,
        titleSpacing: 16,
        title: const AppBrand(),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: IconButton(
              key: const Key('theme-toggle'),
              onPressed: widget.onThemeToggle,
              tooltip: widget.isDarkMode ? 'Use light theme' : 'Use dark theme',
              style: IconButton.styleFrom(
                backgroundColor:
                    widget.isDarkMode ? AppColors.white : AppColors.ink,
                foregroundColor:
                    widget.isDarkMode ? AppColors.ink : AppColors.white,
                minimumSize: const Size(44, 44),
              ),
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: Icon(
                  widget.isDarkMode
                      ? Icons.light_mode_rounded
                      : Icons.dark_mode_rounded,
                  key: ValueKey<bool>(widget.isDarkMode),
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: NavigationBar(
        key: const Key('main-navigation'),
        selectedIndex: _currentIndex,
        onDestinationSelected: (int index) {
          setState(() => _currentIndex = index);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_rounded),
            selectedIcon: Icon(Icons.tune_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
