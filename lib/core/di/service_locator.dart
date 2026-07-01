import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:progressive_byte/core/network/api_client.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:progressive_byte/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';
import 'package:progressive_byte/features/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signin_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signout_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signup_usecase.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:progressive_byte/features/theme/data/repositories/theme_repository_impl.dart';
import 'package:progressive_byte/features/theme/domain/repositories/theme_repository.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    await Hive.initFlutter();

    // Core
    getIt.registerLazySingleton<LocalStorageService>(() => LocalStorageService());
    getIt.registerLazySingleton<ApiClient>(() => ApiClient(localStorageService: getIt<LocalStorageService>()));

    // Theme
    getIt.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(getIt<LocalStorageService>()));
    getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit(getIt<ThemeRepository>()));

    // Auth — data sources
    getIt.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(getIt<LocalStorageService>()));
    getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(getIt<ApiClient>()));

    // Auth — repository
    getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remote: getIt<AuthRemoteDataSource>(), local: getIt<AuthLocalDataSource>()),
    );

    // Auth — use cases
    getIt.registerLazySingleton<SigninUsecase>(() => SigninUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<SignupUsecase>(() => SignupUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<SignoutUsecase>(() => SignoutUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<GetCachedUserUsecase>(() => GetCachedUserUsecase(getIt<AuthRepository>()));

    // Auth — bloc (singleton so user data persists across all screens)
    getIt.registerLazySingleton<AuthBloc>(
      () => AuthBloc(
        getIt<SigninUsecase>(),
        getIt<SignupUsecase>(),
        getIt<SignoutUsecase>(),
        getIt<GetCachedUserUsecase>(),
      ),
    );
  }
}
