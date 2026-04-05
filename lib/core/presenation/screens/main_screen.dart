import 'dart:ui';
import 'package:daleelak/features/places/presentation/screens/home_screen.dart';
import 'package:daleelak/features/places/presentation/screens/map_screen.dart';
import 'package:daleelak/core/presenation/screens/settings_screen.dart';
import 'package:daleelak/features/favourite/presentation/screens/favorite_screen.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const MainMapScreen(),
    const FavoritesScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      extendBody: true,
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(isDark ? 80 : 30),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: NavigationBar(
              height: 70,
              elevation: 0,
              backgroundColor: isDark
                  ? colorScheme.surface.withAlpha(180)
                  : colorScheme.surface.withAlpha(220),
              selectedIndex: _selectedIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              indicatorColor: colorScheme.primary.withAlpha(40),
              labelBehavior:
                  NavigationDestinationLabelBehavior.onlyShowSelected,
              destinations: [
                NavigationDestination(
                  icon: Icon(
                    Icons.home_outlined,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  selectedIcon: Icon(
                    Icons.home_rounded,
                    color: colorScheme.primary,
                  ),
                  label: 'الرئيسية',
                ),
                NavigationDestination(
                  icon: Icon(
                    Icons.map_outlined,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  selectedIcon: Icon(
                    Icons.map_rounded,
                    color: colorScheme.primary,
                  ),
                  label: 'الخريطة',
                ),
                NavigationDestination(
                  icon: Icon(
                    Icons.favorite_outline_rounded,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  selectedIcon: Icon(
                    Icons.favorite_rounded,
                    color: colorScheme.primary,
                  ),
                  label: 'المفضلة',
                ),
                NavigationDestination(
                  icon: Icon(
                    Icons.settings_outlined,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  selectedIcon: Icon(
                    Icons.settings_rounded,
                    color: colorScheme.primary,
                  ),
                  label: 'الإعدادات',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
