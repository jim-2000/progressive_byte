import 'package:progressive_byte/features/auth/domain/entities/user_entity.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';

class SignupUsecase {
  final AuthRepository _repository;

  SignupUsecase(this._repository);

  Future<UserEntity> call(String name, String email, String password) =>
      _repository.signup(name, email, password);
}
