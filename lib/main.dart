import 'package:flutter/material.dart';
import 'package:progressive_byte/app.dart';
import 'package:progressive_byte/core/di/service_locator.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ServiceLocator.init();
  await getIt<LocalStorageService>().init();

  runApp(const App());
}
