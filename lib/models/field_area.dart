/// Holds calculated area data for a completed field polygon.
class FieldArea {
  /// Polygon area in square metres (raw value from SphericalUtil).
  final double squareMeters;

  /// Number of GPS waypoints used to form the polygon.
  final int pointCount;

  /// Mean horizontal GPS accuracy across the session (metres).
  final double? averageAccuracy;

  const FieldArea({
    required this.squareMeters,
    required this.pointCount,
    this.averageAccuracy,
  });

  // ── Conversions ─────────────────────────────────────────────────────────────

  /// 1 m² = 0.000247105 acres
  double get acres => squareMeters * 0.000247105;

  /// 1 m² = 0.0001 hectares
  double get hectares => squareMeters * 0.0001;

  // ── Display strings ─────────────────────────────────────────────────────────

  String get squareMetersDisplay =>
      '${_fmt(squareMeters)} m²';

  String get acresDisplay => _fmt(acres);

  String get hectaresDisplay => _fmt(hectares, decimals: 4);

  String get accuracyDisplay => averageAccuracy != null
      ? '±${averageAccuracy!.toStringAsFixed(1)} m'
      : 'N/A';

  String _fmt(double v, {int decimals = 2}) =>
      v.toStringAsFixed(decimals);
}
