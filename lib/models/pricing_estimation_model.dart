import '../utils/currency_formatter.dart';

/// Represents a detailed biomass pricing estimation.
class PricingEstimation {
  final String id;
  final String fieldId;
  final String farmerId;
  final String cropType;
  final double estimatedTonnes;
  final double biomassRate;
  final double handlingCost;
  final double transportCost;
  final double platformFee;
  final double farmerEarnings;
  final double industryTotalCost;
  final double distanceKm;
  final DateTime createdAt;

  PricingEstimation({
    required this.id,
    required this.fieldId,
    required this.farmerId,
    required this.cropType,
    required this.estimatedTonnes,
    required this.biomassRate,
    required this.handlingCost,
    required this.transportCost,
    required this.platformFee,
    required this.farmerEarnings,
    required this.industryTotalCost,
    required this.distanceKm,
    required this.createdAt,
  });

  factory PricingEstimation.fromJson(Map<String, dynamic> json) {
    return PricingEstimation(
      id: json['id'] as String,
      fieldId: json['field_id'] as String,
      farmerId: json['farmer_id'] as String,
      cropType: json['crop_type'] as String,
      estimatedTonnes: (json['estimated_tonnes'] as num).toDouble(),
      biomassRate: (json['biomass_rate'] as num).toDouble(),
      handlingCost: (json['handling_cost'] as num).toDouble(),
      transportCost: (json['transport_cost'] as num).toDouble(),
      platformFee: (json['platform_fee'] as num).toDouble(),
      farmerEarnings: (json['farmer_earnings'] as num).toDouble(),
      industryTotalCost: (json['industry_total_cost'] as num).toDouble(),
      distanceKm: (json['distance_km'] as num).toDouble(),
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'field_id': fieldId,
      'farmer_id': farmerId,
      'crop_type': cropType,
      'estimated_tonnes': estimatedTonnes,
      'biomass_rate': biomassRate,
      'handling_cost': handlingCost,
      'transport_cost': transportCost,
      'platform_fee': platformFee,
      'farmer_earnings': farmerEarnings,
      'industry_total_cost': industryTotalCost,
      'distance_km': distanceKm,
    };
  }

  /// Breakdown of calculations for UI display
  Map<String, String> get breakdown {
    return {
      'Biomass Rate': '${CurrencyFormatter.format(biomassRate)} / tonne',
      'Gross Value': CurrencyFormatter.format(biomassRate * estimatedTonnes),
      'Handling Cost': CurrencyFormatter.format(handlingCost),
      'Transport Cost': CurrencyFormatter.format(transportCost),
      'Platform Fee': CurrencyFormatter.format(platformFee),
    };
  }
}
