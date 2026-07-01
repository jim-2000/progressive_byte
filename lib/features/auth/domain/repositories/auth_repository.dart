import 'package:progressive_byte/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signin(String email, String password);
  Future<UserEntity> signup(String name, String email, String password);
  Future<void> signout();
  bool get isAuthenticated;
  UserEntity? getCachedUser();
}
