import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';

class AddLocationUsecase {
  final LocationRepository _repository;
  AddLocationUsecase(this._repository);

  Future<LocationEntity> call(LocationEntity entity) => _repository.addLocation(entity);
}
