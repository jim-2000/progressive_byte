import 'package:flutter/material.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String? subtitle;
  final Widget? action;
  final double height;
  const CustomAppBar({super.key, required this.title, this.subtitle, this.action, this.height = kToolbarHeight});

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final isLight = Theme.of(context).brightness == Brightness.light;
    return AppBar(
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title),
          if (subtitle != null)
            Text(subtitle!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      color: isLight ? LightColors.grey : DarkColors.grey,
                    )),
        ],
      ),
      titleTextStyle: Theme.of(context).textTheme.headlineMedium,
      automaticallyImplyLeading: false,
      actions: action != null ? [action!, const SizedBox(width: 16)] : null,
    );
  }
}
