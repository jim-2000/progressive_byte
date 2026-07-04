import 'package:progressive_byte/features/location/domain/entities/location_entity.dart';

abstract class LocationEvent {}

class LocationStarted extends LocationEvent {}

class LocationRefreshRequested extends LocationEvent {}

class LocationSearchChanged extends LocationEvent {
  final String query;
  LocationSearchChanged(this.query);
}

class LocationAddRequested extends LocationEvent {
  final LocationEntity entity;
  LocationAddRequested(this.entity);
}

class LocationUpdateRequested extends LocationEvent {
  final LocationEntity entity;
  LocationUpdateRequested(this.entity);
}

class LocationDeleteRequested extends LocationEvent {
  final String id;
  LocationDeleteRequested(this.id);
}
