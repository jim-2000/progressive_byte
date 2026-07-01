import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:progressive_byte/components/app_bottom_nav.dart';
import 'package:progressive_byte/features/home/presentation/screen/home_screen.dart';
import 'package:progressive_byte/features/profile/presentation/screen/profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  List<Widget> _screens = [
    const HomeScreen(),
    // location
    // sync
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
    );
  }
}
