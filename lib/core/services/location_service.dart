
import 'package:geolocator/geolocator.dart';

enum LocationStatus {
  success,
  serviceDisabled,
  permissionDenied,
  permissionDeniedForever,
  failed,
}

class LocationResult {
  const LocationResult({
    required this.status,
    this.position,
  });

  final LocationStatus status;
  final Position? position;
}

class LocationService {
  Future<LocationResult> getCurrentLocation() async {
    try {
      // Check whether location services are enabled on the phone.
      final serviceEnabled =
          await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        return const LocationResult(
          status: LocationStatus.serviceDisabled,
        );
      }

      // Check the app's current location permission.
      var permission = await Geolocator.checkPermission();

      // Ask the user if permission has not yet been granted.
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.denied) {
        return const LocationResult(
          status: LocationStatus.permissionDenied,
        );
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationResult(
          status: LocationStatus.permissionDeniedForever,
        );
      }

      // Retrieve the current position.
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );

      return LocationResult(
        status: LocationStatus.success,
        position: position,
      );
    } catch (_) {
      return const LocationResult(
        status: LocationStatus.failed,
      );
    }
  }
}
