import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../models/field_area.dart';
import '../models/location_model.dart';
import '../models/tracking_session.dart';
import '../services/area_calculator.dart';

/// ChangeNotifier that drives all GPS-tracking and polygon state.
///
/// Phase 2: startTracking / stopTracking / position stream / 3 m filter.
/// Phase 3: finishMapping → validates points, calculates polygon area.
///
/// PERFORMANCE OPTIMIZATION:
/// - currentLocationNotifier is separate to avoid rebuilding UI on every GPS update
/// - Only main state changes (points added, status changed) trigger notifyListeners()
/// - Components that need live location updates should listen to currentLocationNotifier separately
class TrackingNotifier extends ChangeNotifier {
  // ── Private state ──────────────────────────────────────────────────────────

  TrackingStatus _status = TrackingStatus.idle;
  TrackingSession _session = const TrackingSession(points: []);
  FieldArea? _fieldArea;
  String? _errorMessage;
  StreamSubscription<Position>? _positionSub;

  MappingMode _mappingMode = MappingMode.gps;

  /// Phase 4 — tracks whether this session's field has been saved.
  bool _isSaved = false;
  bool _isSaving = false;

  // Accumulated accuracy readings for session average
  final List<double> _accuracyReadings = [];

  /// Separate notifier for current location to avoid cascading rebuilds
  /// from every GPS update. Components that need live location should listen
  /// to this directly instead of watching the main TrackingNotifier.
  final currentLocationNotifier = ValueNotifier<LocationModel?>(null);

  // ── Public getters ─────────────────────────────────────────────────────────

  TrackingStatus get status => _status;
  TrackingSession get session => _session;
  LocationModel? get currentLocation => currentLocationNotifier.value;
  FieldArea? get fieldArea => _fieldArea;
  List<LatLng> get fieldPoints => _session.points;
  int get pointCount => _session.points.length;
  String? get errorMessage => _errorMessage;
  MappingMode get mappingMode => _mappingMode;

  double get currentAreaSqM {
    if (_session.points.length < 3) return 0.0;
    return AreaCalculator.computeArea(_session.points);
  }

  bool get isTracking => _status == TrackingStatus.tracking;
  bool get isCompleted => _status == TrackingStatus.completed;
  bool get isSaved => _isSaved;
  bool get isSaving => _isSaving;

  /// True when horizontal GPS accuracy is worse than 20 m.
  bool get isLowAccuracy {
    final acc = currentLocation?.accuracy;
    return acc != null && acc > 20.0;
  }

  // ── Phase 2 — Actions ──────────────────────────────────────────────────────

  /// Clears previous session and begins a new GPS recording.
  Future<void> startTracking({MappingMode mode = MappingMode.gps}) async {
    if (_status == TrackingStatus.tracking) return;

    _mappingMode = mode;
    _session = TrackingSession(points: [], startTime: DateTime.now());
    _fieldArea = null;
    _errorMessage = null;
    _accuracyReadings.clear();
    _status = TrackingStatus.tracking;
    notifyListeners(); // Notify once at start

    if (mode == MappingMode.gps) {
      const settings = LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 1, // stream every 1 m; we apply own 3 m store-filter
      );

      _positionSub = Geolocator.getPositionStream(locationSettings: settings)
          .listen(_onPositionUpdate,
              onError: _onStreamError, cancelOnError: false);
    }
  }

  // ── Manual Drawing Actions ──────────────────────────────────────────────────

  void addManualPoint(LatLng point) {
    if (_status != TrackingStatus.tracking ||
        _mappingMode != MappingMode.manual) return;

    final pts = List<LatLng>.from(_session.points)..add(point);
    _session = _session.copyWith(points: pts);
    notifyListeners();
  }

  void removeLastPoint() {
    if (_status != TrackingStatus.tracking ||
        _mappingMode != MappingMode.manual) return;
    if (_session.points.isEmpty) return;

    final pts = List<LatLng>.from(_session.points)..removeLast();
    _session = _session.copyWith(points: pts);
    notifyListeners();
  }

  void clearPoints() {
    if (_status != TrackingStatus.tracking ||
        _mappingMode != MappingMode.manual) return;

    _session = _session.copyWith(points: []);
    notifyListeners();
  }

  /// Stops the GPS stream and freezes the collected points (no polygon).
  void stopTracking() {
    _positionSub?.cancel();
    _positionSub = null;
    _session = _session.copyWith(endTime: DateTime.now());
    _status = TrackingStatus.stopped;
    notifyListeners();
  }

  // ── Phase 3 — Finish & close polygon ──────────────────────────────────────

  /// Stops tracking, validates points, creates the closed polygon, and
  /// calculates the field area. Sets [status] to [TrackingStatus.completed]
  /// on success, or surfaces a validation error.
  void finishMapping() {
    // Stop stream first.
    _positionSub?.cancel();
    _positionSub = null;
    _session = _session.copyWith(endTime: DateTime.now());

    // Validate minimum point count.
    final validationError = AreaCalculator.validate(fieldPoints);
    if (validationError != null) {
      _errorMessage = validationError;
      _status = TrackingStatus.stopped; // stay stopped, not completed
      notifyListeners();
      return;
    }

    // Calculate area using maps_toolkit SphericalUtil.
    final areaSqM = AreaCalculator.computeArea(fieldPoints);

    // Average accuracy across the session.
    final avgAcc = _accuracyReadings.isNotEmpty
        ? _accuracyReadings.reduce((a, b) => a + b) / _accuracyReadings.length
        : null;

    _fieldArea = FieldArea(
      squareMeters: areaSqM,
      pointCount: pointCount,
      averageAccuracy: avgAcc,
    );

    _errorMessage = null;
    _status = TrackingStatus.completed;
    notifyListeners();
  }

  /// Marks the current session as saved (called by the save dialog on success).
  void markSaved() {
    _isSaved = true;
    _isSaving = false;
    notifyListeners();
  }

  /// Sets the saving spinner state (called while Supabase call is in flight).
  void setSaving(bool value) {
    _isSaving = value;
    notifyListeners();
  }

  /// Resets everything back to idle (clears polygon, area, points).
  void reset() {
    _positionSub?.cancel();
    _positionSub = null;
    _session = const TrackingSession(points: []);
    _fieldArea = null;
    _status = TrackingStatus.idle;
    _errorMessage = null;
    currentLocationNotifier.value = null;
    _accuracyReadings.clear();
    _isSaved = false;
    _isSaving = false;
    notifyListeners();
  }

  // ── Stream handlers ────────────────────────────────────────────────────────

  void _onPositionUpdate(Position pos) {
    final newLatLng = LatLng(pos.latitude, pos.longitude);

    // Update current location notifier for UI display (doesn't trigger notifier rebuild)
    currentLocationNotifier.value = LocationModel(
      latitude: pos.latitude,
      longitude: pos.longitude,
      accuracy: pos.accuracy,
      altitude: pos.altitude,
      timestamp: pos.timestamp,
    );

    // Track accuracy for session average (used in summary card).
    if (pos.accuracy > 0) _accuracyReadings.add(pos.accuracy);

    // ── 3 m distance filter ────────────────────────────────────────────────
    final pts = List<LatLng>.from(_session.points);
    if (pts.isNotEmpty) {
      final dist = Geolocator.distanceBetween(
        pts.last.latitude,
        pts.last.longitude,
        newLatLng.latitude,
        newLatLng.longitude,
      );
      if (dist < 3.0) {
        // Don't notify - location update is sufficient via currentLocationNotifier
        return;
      }
    }

    // Only notify when a new point is actually added to the session
    pts.add(newLatLng);
    _session = _session.copyWith(points: pts);
    notifyListeners();
  }

  void _onStreamError(Object error) {
    _errorMessage = 'GPS stream error. Check location services and try again.';
    _status = TrackingStatus.error;
    _positionSub?.cancel();
    notifyListeners();
  }

  // ── Cleanup ────────────────────────────────────────────────────────────────

  @override
  void dispose() {
    _positionSub?.cancel();
    currentLocationNotifier.dispose();
    super.dispose();
  }
}
