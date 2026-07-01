import 'dart:convert';

import 'package:progressive_byte/features/auth/data/models/user_model.dart';
import 'package:progressive_byte/service/local_storage_key.dart';
import 'package:progressive_byte/service/local_storage_service.dart';

abstract class AuthLocalDataSource {
  Future<void> saveTokens({required String accessToken, required String refreshToken});
  String? getAccessToken();
  String? getRefreshToken();
  Future<void> clearTokens();
  Future<void> saveUser({required UserModel user});
  UserModel? getUser();
  Future<void> clearUser();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorageService _storage;

  AuthLocalDataSourceImpl(this._storage);

  @override
  Future<void> saveTokens({required String accessToken, required String refreshToken}) async {
    await _storage.setString(LocalStorageKey.accessToken, accessToken);
    await _storage.setString(LocalStorageKey.refreshToken, refreshToken);
  }

  @override
  String? getAccessToken() => _storage.getString(LocalStorageKey.accessToken);

  @override
  String? getRefreshToken() => _storage.getString(LocalStorageKey.refreshToken);

  @override
  Future<void> clearTokens() async {
    await _storage.remove(LocalStorageKey.accessToken);
    await _storage.remove(LocalStorageKey.refreshToken);
  }

  @override
  Future<void> saveUser({required UserModel user}) async {
    await _storage.setString(LocalStorageKey.user, jsonEncode(user.toJson()));
  }

  @override
  UserModel? getUser() {
    final raw = _storage.getString(LocalStorageKey.user);
    if (raw == null) return null;
    return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  @override
  Future<void> clearUser() => _storage.remove(LocalStorageKey.user);
}
