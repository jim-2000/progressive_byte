import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';

class GetLocationsUsecase {
  final LocationRepository _repository;
  GetLocationsUsecase(this._repository);

  Future<List<LocationEntity>> call() => _repository.getLocations();
}
