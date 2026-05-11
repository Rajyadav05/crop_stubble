import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Method of creating a field.
enum MappingMode {
  /// GPS walking around the field boundary.
  gps,

  /// Tapping points manually on the map.
  manual,
}

/// Lifecycle states of a field-mapping session.
enum TrackingStatus {
  /// No session active — waiting for user to start.
  idle,

  /// Actively recording GPS path.
  tracking,

  /// Recording stopped; points preserved in memory.
  stopped,

  /// Polygon created and area calculated — Phase 3 terminal state.
  completed,

  /// A GPS error occurred during tracking.
  error,
}

/// Immutable snapshot of one field-mapping session.
class TrackingSession {
  /// Ordered GPS waypoints collected during this session.
  final List<LatLng> points;

  /// UTC timestamp when recording began.
  final DateTime? startTime;

  /// UTC timestamp when recording ended (null while active).
  final DateTime? endTime;

  const TrackingSession({
    required this.points,
    this.startTime,
    this.endTime,
  });

  TrackingSession copyWith({
    List<LatLng>? points,
    DateTime? startTime,
    DateTime? endTime,
  }) =>
      TrackingSession(
        points: points ?? this.points,
        startTime: startTime ?? this.startTime,
        endTime: endTime ?? this.endTime,
      );

  /// Elapsed time since session started.
  Duration? get duration {
    if (startTime == null) return null;
    return (endTime ?? DateTime.now()).difference(startTime!);
  }

  /// MM:SS formatted duration string.
  String get durationDisplay {
    final d = duration;
    if (d == null) return '--:--';
    final mm = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final ss = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$mm:$ss';
  }
}
