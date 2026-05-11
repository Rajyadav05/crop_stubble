/// Lightweight model representing a GPS position captured from the device.
/// Designed to be easily serialisable for future Supabase storage (Phase 2+).
class LocationModel {
  /// Latitude in decimal degrees (WGS-84).
  final double latitude;

  /// Longitude in decimal degrees (WGS-84).
  final double longitude;

  /// Horizontal accuracy in metres — lower is better.
  final double? accuracy;

  /// Altitude above sea level in metres (may be null on some devices).
  final double? altitude;

  /// UTC timestamp when this position was recorded.
  final DateTime timestamp;

  const LocationModel({
    required this.latitude,
    required this.longitude,
    this.accuracy,
    this.altitude,
    required this.timestamp,
  });

  /// Human-readable latitude string, e.g. "12.971600°N".
  String get latitudeDisplay {
    final dir = latitude >= 0 ? 'N' : 'S';
    return '${latitude.abs().toStringAsFixed(6)}°$dir';
  }

  /// Human-readable longitude string, e.g. "77.594600°E".
  String get longitudeDisplay {
    final dir = longitude >= 0 ? 'E' : 'W';
    return '${longitude.abs().toStringAsFixed(6)}°$dir';
  }

  /// Short display string combining both coordinates.
  String get coordinatesDisplay => '$latitudeDisplay, $longitudeDisplay';

  @override
  String toString() =>
      'LocationModel(lat: $latitude, lng: $longitude, accuracy: ${accuracy?.toStringAsFixed(1)}m)';
}
