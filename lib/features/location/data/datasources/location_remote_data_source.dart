import 'package:progressive_byte/core/constants/api_url.dart';
import 'package:progressive_byte/core/network/api_client.dart';
import 'package:progressive_byte/features/location/data/models/location_model.dart';
import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';

abstract class LocationRemoteDataSource {
  Future<List<LocationModel>> getLocations();
  Future<LocationModel> addLocation(LocationEntity entity);
  Future<LocationModel> updateLocation(LocationEntity entity);
  Future<void> deleteLocation(String id);
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final ApiClient _apiClient;
  LocationRemoteDataSourceImpl(this._apiClient);

  @override
  Future<List<LocationModel>> getLocations() async {
    final response = await _apiClient.get(ApiUrl.locations);
    if (!response.success) throw Exception(response.error);
    final list = (response.data as Map<String, dynamic>)['data'] as List<dynamic>;
    return list.map((e) => LocationModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<LocationModel> addLocation(LocationEntity entity) async {
    final response = await _apiClient.post(
      ApiUrl.locations,
      body: LocationModel.fromEntity(entity).toCreateJson(),
    );
    if (!response.success) throw Exception(response.error);
    final data = (response.data as Map<String, dynamic>)['data'];
    return LocationModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<LocationModel> updateLocation(LocationEntity entity) async {
    final response = await _apiClient.put(
      '${ApiUrl.locations}/${entity.id}',
      body: LocationModel.fromEntity(entity).toUpdateJson(),
    );
    if (!response.success) throw Exception(response.error);
    final data = (response.data as Map<String, dynamic>)['data'];
    return LocationModel.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<void> deleteLocation(String id) async {
    final response = await _apiClient.delete('${ApiUrl.locations}/$id');
    if (!response.success) throw Exception(response.error);
  }
}
