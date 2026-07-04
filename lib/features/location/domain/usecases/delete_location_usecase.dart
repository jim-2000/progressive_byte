import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';

class DeleteLocationUsecase {
  final LocationRepository _repository;
  DeleteLocationUsecase(this._repository);

  Future<void> call(String id) => _repository.deleteLocation(id);
}
