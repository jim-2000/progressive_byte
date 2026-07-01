import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class ThemeSwitcherTile extends StatelessWidget {
  const ThemeSwitcherTile({super.key});

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    return ListTile(
      leading: Container(
        width: 36,
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: isLight ? LightColors.surfaceAlt : DarkColors.surfaceAlt, borderRadius: BorderRadius.circular(AppRadius.sm)),
        child: Icon(isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined, size: 18),
      ),
      title: Text('Dark mode', style: Theme.of(context).textTheme.bodyLarge),
      trailing: Switch(
        value: isDark,
        onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
      ),
    );
  }
}
