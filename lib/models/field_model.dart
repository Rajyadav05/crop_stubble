import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'field_area.dart';

/// Dart representation of one row in the Supabase `fields` table.
class FieldModel {
  final String id;
  final String? farmerId; // Associated farmer ID
  final String fieldName;
  final String? cropType;
  final double areaSqMeters;
  final double areaAcres;
  final double areaHectares;
  final List<LatLng> coordinates;
  final DateTime createdAt;

  const FieldModel({
    required this.id,
    this.farmerId,
    required this.fieldName,
    this.cropType,
    required this.areaSqMeters,
    required this.areaAcres,
    required this.areaHectares,
    required this.coordinates,
    required this.createdAt,
  });

  // ── Serialisation ──────────────────────────────────────────────────────────

  /// Builds a [FieldModel] from a Supabase row map.
  factory FieldModel.fromJson(Map<String, dynamic> json) {
    final rawCoords = json['coordinates'] as List<dynamic>;
    final coords = rawCoords.map((c) {
      final map = c as Map<String, dynamic>;
      return LatLng(
        (map['lat'] as num).toDouble(),
        (map['lng'] as num).toDouble(),
      );
    }).toList();

    return FieldModel(
      id: json['id'] as String,
      farmerId: json['farmer_id'] as String?,
      fieldName: json['field_name'] as String,
      cropType: json['crop_type'] as String?,
      areaSqMeters: (json['area_sq_meters'] as num).toDouble(),
      areaAcres: (json['area_acres'] as num).toDouble(),
      areaHectares: (json['area_hectares'] as num).toDouble(),
      coordinates: coords,
      createdAt: DateTime.parse(json['created_at'] as String).toLocal(),
    );
  }

  /// Converts to a map for Supabase insert.
  Map<String, dynamic> toInsertJson() {
    final json = {
      'field_name': fieldName,
      'crop_type': cropType,
      'area_sq_meters': areaSqMeters,
      'area_acres': areaAcres,
      'area_hectares': areaHectares,
      'coordinates': coordinates
          .map((p) => {'lat': p.latitude, 'lng': p.longitude})
          .toList(),
    };
    
    if (farmerId != null) {
      json['farmer_id'] = farmerId!;
    }
    
    return json;
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  /// Converts this record's area data to a [FieldArea] for display.
  FieldArea toFieldArea() => FieldArea(
        squareMeters: areaSqMeters,
        pointCount: coordinates.length,
      );

  /// Formatted creation date string.
  String get formattedDate {
    return '${createdAt.day.toString().padLeft(2, '0')}/'
        '${createdAt.month.toString().padLeft(2, '0')}/'
        '${createdAt.year}';
  }

  /// Short area summary string.
  String get areaSummary =>
      '${areaAcres.toStringAsFixed(3)} ac  •  '
      '${areaHectares.toStringAsFixed(4)} ha';
}
