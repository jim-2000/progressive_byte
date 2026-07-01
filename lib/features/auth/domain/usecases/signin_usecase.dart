import 'package:progressive_byte/features/auth/domain/entities/user_entity.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';

class SigninUsecase {
  final AuthRepository _repository;

  SigninUsecase(this._repository);

  Future<UserEntity> call(String email, String password) => _repository.signin(email, password);
}
