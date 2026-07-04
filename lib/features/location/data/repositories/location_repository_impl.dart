import 'package:progressive_byte/features/location/data/datasources/location_remote_data_source.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';
import 'package:progressive_byte/features/location/domain/repositories/location_repository.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource _remote;
  LocationRepositoryImpl(this._remote);

  @override
  Future<List<LocationEntity>> getLocations() => _remote.getLocations();

  @override
  Future<LocationEntity> addLocation(LocationEntity entity) => _remote.addLocation(entity);

  @override
  Future<LocationEntity> updateLocation(LocationEntity entity) => _remote.updateLocation(entity);

  @override
  Future<void> deleteLocation(String id) => _remote.deleteLocation(id);
}
