import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/profile/presentation/widgets/profile_theme_switcher.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ProfileMenuItemData {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const ProfileMenuItemData({required this.icon, required this.label, this.onTap});
}

class ProfileMenuList extends StatelessWidget {
  final List<ProfileMenuItemData> items;

  const ProfileMenuList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            _ProfileMenuItem(data: items[i]),
            if (i != items.length - 1) Divider(height: .5),
          ],
          const Divider(height: 1),
          const ThemeSwitcherTile(),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final ProfileMenuItemData data;
  const _ProfileMenuItem({required this.data});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return ListTile(
      onTap: data.onTap,
      leading: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: isLight ? LightColors.surfaceAlt : DarkColors.surfaceAlt, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Icon(data.icon, size: 18),
      ),
      title: Text(data.label, style: Theme.of(context).textTheme.bodyLarge),
      trailing: const Icon(Icons.chevron_right, size: 20),
    );
  }
}
