import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';

class LocationModel extends LocationEntity {
  const LocationModel({
    required super.id,
    required super.name,
    required super.latitude,
    required super.longitude,
    required super.radiusMeters,
    required super.isActive,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) => LocationModel(
        id: json['id'] as String,
        name: json['location_name'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        radiusMeters: json['radius_m'] as int,
        isActive: json['is_active'] as bool? ?? true,
      );

  Map<String, dynamic> toCreateJson() => {
        'location_name': name,
        'latitude': latitude,
        'longitude': longitude,
        'radius_m': radiusMeters,
      };

  Map<String, dynamic> toUpdateJson() => {
        'location_name': name,
        'latitude': latitude,
        'longitude': longitude,
        'radius_m': radiusMeters,
        'is_active': isActive,
      };

  static LocationModel fromEntity(LocationEntity e) => LocationModel(
        id: e.id,
        name: e.name,
        latitude: e.latitude,
        longitude: e.longitude,
        radiusMeters: e.radiusMeters,
        isActive: e.isActive,
      );
}
