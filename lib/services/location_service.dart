import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart'
    as ph; // aliased to avoid name collision with static method

import '../models/location_model.dart';

/// Enum representing the possible states of location permission / availability.
enum LocationStatus {
  /// Permission not yet requested.
  initial,

  /// Currently fetching the location.
  loading,

  /// Location successfully obtained.
  success,

  /// User denied location permission.
  permissionDenied,

  /// User permanently denied location permission (requires app settings).
  permissionDeniedForever,

  /// Device GPS / location services are turned off.
  serviceDisabled,

  /// An unexpected error occurred.
  error,
}

/// Service class that encapsulates all GPS and permission logic.
/// All public methods are `static` for convenient access without DI (Phase 1).
class LocationService {
  LocationService._(); // prevent instantiation

  // ── Permission ─────────────────────────────────────────────────────────────

  /// Requests location permission and returns the resulting [LocationStatus].
  /// Handles all edge cases: denied, permanently denied, service disabled.
  static Future<LocationStatus> requestPermission() async {
    // First check if location services (GPS) are enabled at OS level.
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return LocationStatus.serviceDisabled;
    }

    // Check / request the runtime permission via permission_handler.
    final status = await ph.Permission.locationWhenInUse.request();

    if (status.isGranted) {
      return LocationStatus.success;
    } else if (status.isPermanentlyDenied) {
      return LocationStatus.permissionDeniedForever;
    } else {
      return LocationStatus.permissionDenied;
    }
  }

  // ── Location ───────────────────────────────────────────────────────────────

  /// Fetches the current device location with **high accuracy**.
  ///
  /// Returns a [LocationModel] on success, or `null` on failure.
  /// The caller should handle the [LocationStatus] state separately.
  static Future<LocationModel?> getCurrentLocation() async {
    try {
      final Position position = await Geolocator.getCurrentPosition(
        // High accuracy uses GPS hardware rather than network / wifi.
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 30),
        ),
      );

      return LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        altitude: position.altitude,
        timestamp: position.timestamp,
      );
    } catch (e) {
      // Swallow error here; callers check the returned null and show UI state.
      return null;
    }
  }

  // ── Convenience ────────────────────────────────────────────────────────────

  /// Opens the device app-settings page so the user can manually grant
  /// permission when it has been permanently denied.
  static Future<void> openAppSettings() async {
    // Uses permission_handler's top-level function (aliased as `ph`).
    await ph.openAppSettings();
  }

  /// Opens the device location-settings page.
  static Future<void> openLocationSettings() async {
    await Geolocator.openLocationSettings();
  }
}
