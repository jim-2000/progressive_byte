import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double height;
  const CustomAppBar({super.key, required this.title, this.height = kToolbarHeight});

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      title: Text(title),
      titleTextStyle: Theme.of(context).textTheme.headlineMedium,
      automaticallyImplyLeading: false,
    );
  }
}
