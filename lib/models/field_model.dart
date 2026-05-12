import 'dart:convert';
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
    // Coordinates may be stored as JSONB array or a decoded List<Map>.
    final dynamic rawCoordsVal = json['coordinates'];
    List<dynamic> rawCoords = [];
    
    if (rawCoordsVal != null) {
      if (rawCoordsVal is List) {
        rawCoords = rawCoordsVal;
      } else if (rawCoordsVal is String && rawCoordsVal.isNotEmpty) {
        try {
          final decoded = jsonDecode(rawCoordsVal);
          if (decoded is List) {
            rawCoords = decoded;
          } else if (decoded is Map) {
            rawCoords = [decoded];
          }
        } catch (_) {}
      } else if (rawCoordsVal is Map) {
        if (rawCoordsVal.containsKey('coordinates') && rawCoordsVal['coordinates'] is List) {
          rawCoords = rawCoordsVal['coordinates'] as List<dynamic>;
        } else {
          rawCoords = [rawCoordsVal];
        }
      }
    }

    final coords = rawCoords.map<LatLng?>((c) {
      if (c is Map) {
        final lat = c['lat'];
        final lng = c['lng'];
        if (lat != null && lng != null) {
          return LatLng((lat as num).toDouble(), (lng as num).toDouble());
        }
      }
      return null;
    }).where((e) => e != null).cast<LatLng>().toList();

    return FieldModel(
      id: json['id'] as String,
      farmerId: json['farmer_id'] as String?,
      fieldName: json['field_name'] as String,
      cropType: json['crop_type'] as String?,
      areaSqMeters: (json['area_sq_meters'] as num).toDouble(),
      areaAcres: (json['area_acres'] as num).toDouble(),
      areaHectares: (json['area_hectares'] as num).toDouble(),
      coordinates: coords,
      createdAt: json['created_at'] is String
          ? DateTime.parse(json['created_at'] as String).toLocal()
          : (json['created_at'] is DateTime
              ? (json['created_at'] as DateTime).toLocal()
              : DateTime.now()),
    );
  }

  /// Converts to a map for Supabase insert.
  Map<String, dynamic> toInsertJson() {
    final json = {
      'field_name': fieldName,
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
  String get areaSummary => '${areaAcres.toStringAsFixed(3)} ac  •  '
      '${areaHectares.toStringAsFixed(4)} ha';
}
