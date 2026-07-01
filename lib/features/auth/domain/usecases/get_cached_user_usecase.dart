import 'package:progressive_byte/features/auth/domain/entities/user_entity.dart';
import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';

class GetCachedUserUsecase {
  final AuthRepository _repository;

  GetCachedUserUsecase(this._repository);

  UserEntity? call() => _repository.getCachedUser();
}
