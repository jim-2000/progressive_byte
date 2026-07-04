import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:progressive_byte/features/location/domain/usecases/add_location_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/delete_location_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/get_locations_usecase.dart';
import 'package:progressive_byte/features/location/domain/usecases/update_location_usecase.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_event.dart';
import 'package:progressive_byte/features/location/presentation/bloc/location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  final GetLocationsUsecase _getLocations;
  final AddLocationUsecase _addLocation;
  final UpdateLocationUsecase _updateLocation;
  final DeleteLocationUsecase _deleteLocation;

  LocationBloc(
    this._getLocations,
    this._addLocation,
    this._updateLocation,
    this._deleteLocation,
  ) : super(LocationInitial()) {
    on<LocationStarted>(_onStarted);
    on<LocationRefreshRequested>(_onStarted);
    on<LocationSearchChanged>(_onSearchChanged);
    on<LocationAddRequested>(_onAdd);
    on<LocationUpdateRequested>(_onUpdate);
    on<LocationDeleteRequested>(_onDelete);
  }

  Future<void> _onStarted(LocationEvent event, Emitter<LocationState> emit) async {
    emit(LocationLoading());
    try {
      final locations = await _getLocations();
      emit(LocationLoaded(locations: locations));
    } catch (e) {
      emit(LocationError(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  void _onSearchChanged(LocationSearchChanged event, Emitter<LocationState> emit) {
    final current = state;
    if (current is LocationLoaded) {
      emit(current.copyWith(query: event.query));
    }
  }

  Future<void> _onAdd(LocationAddRequested event, Emitter<LocationState> emit) async {
    final current = state;
    if (current is! LocationLoaded) return;
    try {
      final created = await _addLocation(event.entity);
      emit(current.copyWith(locations: [...current.locations, created]));
    } catch (e) {
      emit(LocationError(e.toString().replaceFirst('Exception: ', '')));
      emit(current);
    }
  }

  Future<void> _onUpdate(LocationUpdateRequested event, Emitter<LocationState> emit) async {
    final current = state;
    if (current is! LocationLoaded) return;
    try {
      final updated = await _updateLocation(event.entity);
      final list = current.locations.map((l) => l.id == updated.id ? updated : l).toList();
      emit(current.copyWith(locations: list));
    } catch (e) {
      emit(LocationError(e.toString().replaceFirst('Exception: ', '')));
      emit(current);
    }
  }

  Future<void> _onDelete(LocationDeleteRequested event, Emitter<LocationState> emit) async {
    final current = state;
    if (current is! LocationLoaded) return;
    // Optimistic removal
    final optimistic = current.locations.where((l) => l.id != event.id).toList();
    emit(current.copyWith(locations: optimistic));
    try {
      await _deleteLocation(event.id);
    } catch (e) {
      emit(LocationError(e.toString().replaceFirst('Exception: ', '')));
      emit(current);
    }
  }
}
