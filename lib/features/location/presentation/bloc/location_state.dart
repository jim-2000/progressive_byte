import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';

abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final List<LocationEntity> locations;
  final String query;

  LocationLoaded({required this.locations, this.query = ''});

  List<LocationEntity> get filtered {
    if (query.isEmpty) return locations;
    final q = query.toLowerCase();
    return locations.where((l) => l.name.toLowerCase().contains(q)).toList();
  }

  LocationLoaded copyWith({List<LocationEntity>? locations, String? query}) {
    return LocationLoaded(
      locations: locations ?? this.locations,
      query: query ?? this.query,
    );
  }
}

class LocationError extends LocationState {
  final String message;
  LocationError(this.message);
}
