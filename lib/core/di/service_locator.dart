import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:progressive_byte/features/theme/data/repositories/theme_repository_impl.dart';
import 'package:progressive_byte/features/theme/domain/repositories/theme_repository.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    await Hive.initFlutter();
    getIt.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
    getIt.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(getIt<LocalStorageService>()));
    getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit(getIt<ThemeRepository>()));
  }
}
