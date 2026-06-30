import 'package:flutter/material.dart';
import 'package:progressive_byte/features/theme/domain/repositories/theme_repository.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final LocalStorageService _local;

  ThemeRepositoryImpl(this._local);

  @override
  ThemeMode getThemeMode() => _local.getThemeMode();

  @override
  Future<void> saveThemeMode(ThemeMode mode) => _local.saveThemeMode(mode);
}
