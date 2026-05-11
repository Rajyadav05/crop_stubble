// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListingModelImpl _$$ListingModelImplFromJson(Map<String, dynamic> json) =>
    _$ListingModelImpl(
      id: json['id'] as String,
      farmerId: json['farmer_id'] as String,
      fieldId: json['field_id'] as String,
      cropType: json['crop_type'] as String,
      biomassType: json['biomass_type'] as String?,
      residueQuantity: (json['residue_quantity'] as num).toDouble(),
      moistureLevel: (json['moisture_level'] as num?)?.toDouble(),
      expectedPrice: (json['expected_price'] as num).toDouble(),
      estimatedMarketPrice: (json['estimated_market_price'] as num).toDouble(),
      status: $enumDecodeNullable(_$ListingStatusEnumMap, json['status']) ??
          ListingStatus.pending,
      pickupDate: json['pickup_date'] == null
          ? null
          : DateTime.parse(json['pickup_date'] as String),
      harvestDate: json['harvest_date'] == null
          ? null
          : DateTime.parse(json['harvest_date'] as String),
      storageAvailability: json['storage_availability'] as bool? ?? false,
      notes: json['notes'] as String?,
      deletedAt: json['deleted_at'] == null
          ? null
          : DateTime.parse(json['deleted_at'] as String),
      pausedAt: json['paused_at'] == null
          ? null
          : DateTime.parse(json['paused_at'] as String),
      relistedFromId: json['relisted_from_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$ListingModelImplToJson(_$ListingModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'farmer_id': instance.farmerId,
      'field_id': instance.fieldId,
      'crop_type': instance.cropType,
      'biomass_type': instance.biomassType,
      'residue_quantity': instance.residueQuantity,
      'moisture_level': instance.moistureLevel,
      'expected_price': instance.expectedPrice,
      'estimated_market_price': instance.estimatedMarketPrice,
      'status': _$ListingStatusEnumMap[instance.status]!,
      'pickup_date': instance.pickupDate?.toIso8601String(),
      'harvest_date': instance.harvestDate?.toIso8601String(),
      'storage_availability': instance.storageAvailability,
      'notes': instance.notes,
      'deleted_at': instance.deletedAt?.toIso8601String(),
      'paused_at': instance.pausedAt?.toIso8601String(),
      'relisted_from_id': instance.relistedFromId,
      'created_at': instance.createdAt.toIso8601String(),
      'updated_at': instance.updatedAt.toIso8601String(),
    };

const _$ListingStatusEnumMap = {
  ListingStatus.pending: 'pending',
  ListingStatus.approved: 'approved',
  ListingStatus.rejected: 'rejected',
  ListingStatus.flagged: 'flagged',
  ListingStatus.sold: 'sold',
  ListingStatus.paused: 'paused',
  ListingStatus.deleted: 'deleted',
};
