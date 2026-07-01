import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';
import 'package:progressive_byte/router/route_helper.dart';
import 'package:progressive_byte/shared/theme/app_colors.dart';
import 'package:progressive_byte/shared/theme/app_dimens.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _scale = Tween<double>(begin: 0.6, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.6, curve: Curves.easeIn)));

    _controller.forward();
    Future.delayed(const Duration(milliseconds: 2200), checkNGotoNext);
  }

  void checkNGotoNext() {
    if (!mounted) return;
    final isAuthenticated = getIt<AuthRepository>().isAuthenticated;
    if (isAuthenticated) {
      context.goNamed(RouteHelper.dashboardScreen);
    } else {
      context.goNamed(RouteHelper.signinScreen);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: _opacity,
          child: ScaleTransition(
            scale: _scale,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: BrandColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                  ),
                  child: const Icon(Icons.location_on, color: Colors.white, size: 35),
                ),
                const SizedBox(height: AppSpacing.lg),
                RichText(
                  text: TextSpan(
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5),
                    children: [
                      TextSpan(text: 'Field', style: TextStyle(color: Theme.of(context).colorScheme.onSurface)),
                      const TextSpan(text: 'Track', style: TextStyle(color: BrandColors.primary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
