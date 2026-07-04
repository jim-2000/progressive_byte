import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';

abstract class LocationRepository {
  Future<List<LocationEntity>> getLocations();
  Future<LocationEntity> addLocation(LocationEntity entity);
  Future<LocationEntity> updateLocation(LocationEntity entity);
  Future<void> deleteLocation(String id);
}
