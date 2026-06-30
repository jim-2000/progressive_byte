import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/shared/theme/app_theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            title: 'FieldTrack',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            home: Scaffold(
              body: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Hello World!'),
                    ElevatedButton(onPressed: () => context.read<ThemeCubit>().toggleTheme(), child: const Text('Toggle Theme')),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
