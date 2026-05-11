import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;
import 'package:maps_toolkit/maps_toolkit.dart' as mt;

/// Pure-function GIS utilities for Phase 3 polygon calculations.
class AreaCalculator {
  AreaCalculator._();

  /// Minimum number of distinct GPS points to form a valid polygon.
  static const int minPoints = 3;

  // ── Area ───────────────────────────────────────────────────────────────────

  /// Returns the area of the polygon formed by [points] in **square metres**.
  ///
  /// Uses [SphericalUtil.computeArea] from the maps_toolkit package, which
  /// implements the Haversine-based geodesic area calculation on the WGS-84
  /// ellipsoid. Returns 0 if fewer than [minPoints] points are provided.
  static double computeArea(List<gm.LatLng> points) {
    if (points.length < minPoints) return 0;
    final mtPts = points
        .map((p) => mt.LatLng(p.latitude, p.longitude))
        .toList();
    return mt.SphericalUtil.computeArea(mtPts).abs().toDouble();
  }

  // ── Bounding box ───────────────────────────────────────────────────────────

  /// Returns a [LatLngBounds] that tightly contains all [points].
  /// Used to fit the camera over the completed polygon.
  static gm.LatLngBounds computeBounds(List<gm.LatLng> points) {
    assert(points.isNotEmpty);
    double minLat = points.first.latitude;
    double maxLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLng = points.first.longitude;

    for (final p in points) {
      if (p.latitude < minLat) minLat = p.latitude;
      if (p.latitude > maxLat) maxLat = p.latitude;
      if (p.longitude < minLng) minLng = p.longitude;
      if (p.longitude > maxLng) maxLng = p.longitude;
    }

    return gm.LatLngBounds(
      southwest: gm.LatLng(minLat, minLng),
      northeast: gm.LatLng(maxLat, maxLng),
    );
  }

  // ── Validation ─────────────────────────────────────────────────────────────

  /// Returns `null` if [points] can form a valid polygon,
  /// or a user-friendly error string if not.
  static String? validate(List<gm.LatLng> points) {
    if (points.length < minPoints) {
      return 'Need at least $minPoints GPS points to create a polygon. '
          'Only ${points.length} collected — walk further before finishing.';
    }
    return null;
  }
}
