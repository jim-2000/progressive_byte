import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:progressive_byte/core/network/api_client.dart';
import 'package:progressive_byte/core/services/connectivity_service.dart';
import 'package:progressive_byte/core/services/geo_location_service.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:progressive_byte/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';
import 'package:progressive_byte/features/auth/domain/usecases/get_cached_user_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signin_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signout_usecase.dart';
import 'package:progressive_byte/features/auth/domain/usecases/signup_usecase.dart';
import 'package:progressive_byte/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:progressive_byte/features/home/data/datasources/task_local_data_source.dart';
import 'package:progressive_byte/features/home/data/datasources/task_remote_data_source.dart';
import 'package:progressive_byte/features/home/data/repositories/task_repository_impl.dart';
import 'package:progressive_byte/features/home/domain/repositories/task_repository.dart';
import 'package:progressive_byte/features/home/domain/usecases/get_tasks_usecase.dart';
import 'package:progressive_byte/features/home/domain/usecases/sync_tasks_usecase.dart';
import 'package:progressive_byte/features/home/domain/usecases/update_task_usecase.dart';
import 'package:progressive_byte/features/home/presentation/bloc/task_bloc.dart';
import 'package:progressive_byte/features/location/data/datasources/location_remote_data_source.dart';
import 'package:progressive_byte/features/location/data/repositories/location_repository_impl.dart';
import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';
import 'package:progressive_byte/features/location/domain/usecases/add_location_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/delete_location_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/get_locations_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/update_location_usecase.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_bloc.dart';
import 'package:progressive_byte/features/theme/data/repositories/theme_repository_impl.dart';
import 'package:progressive_byte/features/theme/domain/repositories/theme_repository.dart';
import 'package:progressive_byte/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

final getIt = GetIt.instance;

class ServiceLocator {
  static Future<void> init() async {
    await Hive.initFlutter();

    getIt.registerLazySingleton<LocalStorageService>(() => LocalStorageService());

    getIt.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSourceImpl(getIt<LocalStorageService>()));

    getIt.registerLazySingleton<ApiClient>(() => ApiClient(
          localDataSource: getIt<AuthLocalDataSource>(),
          onSessionExpired: () => getIt<AuthBloc>().add(SignoutRequested()),
        ));

    // Theme
    getIt.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(getIt<LocalStorageService>()));
    getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit(getIt<ThemeRepository>()));

    // Auth
    getIt.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(getIt<ApiClient>()));
    getIt.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(remote: getIt<AuthRemoteDataSource>(), local: getIt<AuthLocalDataSource>()));

    getIt.registerLazySingleton<SigninUsecase>(() => SigninUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<SignupUsecase>(() => SignupUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<SignoutUsecase>(() => SignoutUsecase(getIt<AuthRepository>()));
    getIt.registerLazySingleton<GetCachedUserUsecase>(() => GetCachedUserUsecase(getIt<AuthRepository>()));

    getIt.registerLazySingleton<AuthBloc>(() => AuthBloc(
          getIt<SigninUsecase>(),
          getIt<SignupUsecase>(),
          getIt<SignoutUsecase>(),
          getIt<GetCachedUserUsecase>(),
        ));

    // Services
    getIt.registerLazySingleton<ConnectivityService>(() => ConnectivityService());
    getIt.registerLazySingleton<LocationService>(() => LocationService());

    // Tasks
    getIt.registerLazySingleton<TaskLocalDataSource>(() => TaskLocalDataSourceImpl(getIt<LocalStorageService>()));
    getIt.registerLazySingleton<TaskRemoteDataSource>(() => TaskRemoteDataSourceImpl(getIt<ApiClient>()));
    getIt.registerLazySingleton<TaskRepository>(() => TaskRepositoryImpl(
          remote: getIt<TaskRemoteDataSource>(),
          local: getIt<TaskLocalDataSource>(),
        ));

    getIt.registerLazySingleton<GetTasksUsecase>(() => GetTasksUsecase(getIt<TaskRepository>()));
    getIt.registerLazySingleton<UpdateTaskUsecase>(() => UpdateTaskUsecase(getIt<TaskRepository>()));
    getIt.registerLazySingleton<SyncTasksUsecase>(() => SyncTasksUsecase(getIt<TaskRepository>()));

    getIt.registerLazySingleton<TaskBloc>(() => TaskBloc(
          getIt<GetTasksUsecase>(),
          getIt<UpdateTaskUsecase>(),
          getIt<SyncTasksUsecase>(),
          getIt<ConnectivityService>(),
        ));

    // Locations
    getIt.registerLazySingleton<LocationRemoteDataSource>(() => LocationRemoteDataSourceImpl(getIt<ApiClient>()));
    getIt.registerLazySingleton<LocationRepository>(() => LocationRepositoryImpl(getIt<LocationRemoteDataSource>()));

    getIt.registerLazySingleton<GetLocationsUsecase>(() => GetLocationsUsecase(getIt<LocationRepository>()));
    getIt.registerLazySingleton<AddLocationUsecase>(() => AddLocationUsecase(getIt<LocationRepository>()));
    getIt.registerLazySingleton<UpdateLocationUsecase>(() => UpdateLocationUsecase(getIt<LocationRepository>()));
    getIt.registerLazySingleton<DeleteLocationUsecase>(() => DeleteLocationUsecase(getIt<LocationRepository>()));

    getIt.registerLazySingleton<LocationBloc>(() => LocationBloc(
          getIt<GetLocationsUsecase>(),
          getIt<AddLocationUsecase>(),
          getIt<UpdateLocationUsecase>(),
          getIt<DeleteLocationUsecase>(),
        ));
  }
}
