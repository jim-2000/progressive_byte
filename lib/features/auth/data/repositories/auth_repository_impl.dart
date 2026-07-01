import 'package:progressive_byte/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:progressive_byte/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:progressive_byte/features/auth/domain/entities/user_entity.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;

  AuthRepositoryImpl({required AuthRemoteDataSource remote, required AuthLocalDataSource local})
      : _remote = remote,
        _local = local;

  @override
  Future<UserEntity> signin(String email, String password) async {
    final response = await _remote.signin(email, password);
    await _local.saveTokens(accessToken: response.accessToken ?? '', refreshToken: response.refreshToken ?? '');
    await _local.saveUser(user: response.user!);
    return response.user!;
  }

  @override
  Future<UserEntity> signup(String name, String email, String password) async {
    final response = await _remote.signup(name, email, password);
    await _local.saveTokens(
      accessToken: response.accessToken ?? '',
      refreshToken: response.refreshToken ?? '',
    );
    await _local.saveUser(user: response.user!);
    return response.user!;
  }

  @override
  Future<void> signout() async {
    await _local.clearTokens();
    await _local.clearUser();
  }

  @override
  bool get isAuthenticated => _local.getAccessToken() != null;

  @override
  UserEntity? getCachedUser() => _local.getUser();
}
