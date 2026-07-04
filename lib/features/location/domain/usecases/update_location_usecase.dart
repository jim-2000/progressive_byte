import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';

class UpdateLocationUsecase {
  final LocationRepository _repository;
  UpdateLocationUsecase(this._repository);

  Future<LocationEntity> call(LocationEntity entity) => _repository.updateLocation(entity);
}
