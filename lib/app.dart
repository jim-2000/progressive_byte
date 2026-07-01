import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/router/app_router.dart';
import 'package:progressive_byte/shared/theme/app_theme.dart';

class App extends StatelessWidget {
  final AppRouter appRouter;
  const App({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => getIt<ThemeCubit>()),
        // AuthBloc is provided globally so all screens (profile, dashboard) can access it.
        // AuthStarted restores the cached user from local storage on every app launch.
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(AuthStarted()),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: 'FieldTrack',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            routerDelegate: appRouter.router.routerDelegate,
            routeInformationParser: appRouter.router.routeInformationParser,
            routeInformationProvider: appRouter.router.routeInformationProvider,
          );
        },
      ),
    );
  }
}
