import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/app.dart';
import 'package:progressive_byte/core/di/bloc_observer.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/router/app_router.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = AppBlocObserver();
  await ServiceLocator.init();
  await getIt<LocalStorageService>().init();
  final appRouter = AppRouter(); // create it in main

  runApp(App(appRouter: appRouter));
}
