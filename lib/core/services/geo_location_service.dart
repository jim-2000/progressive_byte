import 'package:geolocator/geolocator.dart';

class GeoLocationResult {
  final double latitude;
  final double longitude;
  final String suggestedName;

  const GeoLocationResult({
    required this.latitude,
    required this.longitude,
    required this.suggestedName,
  });
}

class LocationService {
  Future<GeoLocationResult> getCurrentLocation() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw Exception('Location permission denied');
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission permanently denied. Enable it in Settings.');
    }

    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );

    String name = '';

    try {
      // final placemarks = await placemarkFromCoordinates(
      //   position.latitude,
      //   position.longitude,
      // );
      // if (placemarks.isNotEmpty) {
      //   final p = placemarks.first;
      //   final parts = [p.street, p.administrativeArea].where((s) => s != null && s.isNotEmpty).cast<String>().toList();
      //   name = parts.join(', ');
      // }
    } catch (_) {
      // Reverse geocoding is non-fatal; coordinates are still returned
    }

    return GeoLocationResult(
      latitude: position.latitude,
      longitude: position.longitude,
      suggestedName: name,
    );
  }
}
