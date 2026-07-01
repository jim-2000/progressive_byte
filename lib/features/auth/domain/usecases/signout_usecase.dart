import 'package:progressive_byte/features/auth/domain/repositories/auth_repository.dart';

class SignoutUsecase {
  final AuthRepository _repository;

  SignoutUsecase(this._repository);

  Future<void> call() => _repository.signout();
}
