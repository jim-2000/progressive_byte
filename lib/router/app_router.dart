import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:progressive_byte/features/dashboard/presentation/screen/dashboard_screen.dart';
import 'package:progressive_byte/features/signin/presentation/screen/signin_screen.dart';
import 'package:progressive_byte/features/signup/presentation/screen/signup_screen.dart';
import 'package:progressive_byte/features/splash/presentation/screen/splash_screen.dart';
import 'package:progressive_byte/router/route_helper.dart';

class AppRouter {
  final GoRouter _router;

  AppRouter()
      : _router = GoRouter(
          navigatorKey: navigatorKey,
          initialLocation: '/',
          routes: [
            GoRoute(path: '/', name: RouteHelper.splashScreen, builder: (context, state) => const SplashScreen()),
            GoRoute(path: '/signin', name: RouteHelper.signinScreen, builder: (context, state) => const SigninScreen()),
            GoRoute(path: '/signup', name: RouteHelper.signupScreen, builder: (context, state) => const SignupScreen()),
            GoRoute(path: '/dashboard', name: RouteHelper.dashboardScreen, builder: (context, state) => const DashboardScreen()),
          ],
        );

  GoRouter get router => _router;

  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static BuildContext? get globalContext => navigatorKey.currentContext;
}
