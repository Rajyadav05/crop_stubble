import 'package:flutter/material.dart';

/// A card that displays the current latitude and longitude on the map overlay.
/// Designed to be placed in a [Stack] on top of the [GoogleMap] widget.
class CoordinatesCard extends StatelessWidget {
  /// Latitude string (e.g. "12.971600°N")
  final String latitude;

  /// Longitude string (e.g. "77.594600°E")
  final String longitude;

  /// Accuracy in metres. Displayed when non-null.
  final double? accuracy;

  const CoordinatesCard({
    super.key,
    required this.latitude,
    required this.longitude,
    this.accuracy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        // Semi-transparent dark card for readability over the map
        color: Colors.black.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF4CAF50).withValues(alpha: 0.6),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.my_location, color: Color(0xFF69F0AE), size: 15),
              SizedBox(width: 6),
              Text(
                'GPS LOCATION',
                style: TextStyle(
                  color: Color(0xFF69F0AE),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Latitude row
          _CoordRow(label: 'LAT', value: latitude),
          const SizedBox(height: 4),

          // Longitude row
          _CoordRow(label: 'LNG', value: longitude),

          // Accuracy row (only shown when available)
          if (accuracy != null) ...[
            const SizedBox(height: 4),
            _CoordRow(
              label: 'ACC',
              value: '±${accuracy!.toStringAsFixed(1)} m',
              valueColor: _accuracyColor(accuracy!),
            ),
          ],
        ],
      ),
    );
  }

  /// Returns a colour reflecting GPS accuracy quality.
  Color _accuracyColor(double acc) {
    if (acc <= 5) return const Color(0xFF69F0AE); // excellent – green
    if (acc <= 15) return const Color(0xFFFFD740); // good – amber
    return const Color(0xFFFF5252); // poor – red
  }
}

/// A single labelled coordinate row inside the card.
class _CoordRow extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _CoordRow({
    required this.label,
    required this.value,
    this.valueColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 28,
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9E9E9E),
              fontSize: 10,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.0,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
