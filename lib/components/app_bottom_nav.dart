import 'package:flutter/material.dart';

/// Global bottom navigation bar for the app's main tabs.
class AppBottomNav extends StatelessWidget {
  static const _items = [
    BottomNavigationBarItem(icon: Icon(Icons.format_list_bulleted), label: 'Tasks'),
    BottomNavigationBarItem(icon: Icon(Icons.location_on_outlined), label: 'Locations'),
    BottomNavigationBarItem(icon: Icon(Icons.sync), label: 'Sync'),
    BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
  ];

  final int currentIndex;
  final ValueChanged<int>? onTap;

  const AppBottomNav({super.key, required this.currentIndex, this.onTap});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: _items,
    );
  }
}
