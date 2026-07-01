import 'package:flutter/material.dart';
import 'package:progressive_byte/components/app_bottom_nav.dart';
import 'package:progressive_byte/features/home/presentation/screen/home_screen.dart';
import 'package:progressive_byte/features/location/presentation/screen/location_screen.dart';
import 'package:progressive_byte/features/profile/presentation/screen/profile_screen.dart';
import 'package:progressive_byte/features/sync/presentation/screen/sync_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    HomeScreen(),
    LocationScreen(),
    SyncScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: (value) {
          _currentIndex = value;
          setState(() {});
        },
      ),
    );
  }
}
