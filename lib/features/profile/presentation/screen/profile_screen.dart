import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:progressive_byte/components/app_bar.dart';
import 'package:progressive_byte/components/app_bottom_nav.dart';
import 'package:progressive_byte/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:progressive_byte/features/profile/presentation/widgets/profile_menu_list.dart';
import 'package:progressive_byte/features/profile/presentation/widgets/profile_stats_row.dart';
import 'package:progressive_byte/features/profile/presentation/widgets/sign_out_button.dart';
import 'package:progressive_byte/router/route_helper.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static final _menuItems = [
    ProfileMenuItemData(icon: Icons.person_outline, label: 'Edit profile'),
    ProfileMenuItemData(icon: Icons.notifications_outlined, label: 'Notifications', onTap: () {}),
    ProfileMenuItemData(icon: Icons.settings_outlined, label: 'Settings'),
    ProfileMenuItemData(icon: Icons.help_outline, label: 'Help & support'),
  ];

  void _signOut(BuildContext context) => context.goNamed(RouteHelper.signinScreen);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Profile'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ProfileHeaderCard(name: 'John Doe', email: 'john.doe@example.com', role: 'Field User'),
              const SizedBox(height: AppSpacing.md),
              const ProfileStatsRow(tasksDone: '1/5', activeLocations: '3'),
              const SizedBox(height: AppSpacing.md),
              ProfileMenuList(items: _menuItems),
              const SizedBox(height: AppSpacing.lg),
              SignOutButton(onPressed: () => _signOut(context)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const AppBottomNav(currentIndex: 3),
    );
  }
}
