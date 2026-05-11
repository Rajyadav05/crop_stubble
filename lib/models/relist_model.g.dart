// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'relist_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RelistModelImpl _$$RelistModelImplFromJson(Map<String, dynamic> json) =>
    _$RelistModelImpl(
      originalListingId: json['original_listing_id'] as String,
      expectedPrice: (json['expected_price'] as num).toDouble(),
      pickupDate: json['pickup_date'] == null
          ? null
          : DateTime.parse(json['pickup_date'] as String),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$RelistModelImplToJson(_$RelistModelImpl instance) =>
    <String, dynamic>{
      'original_listing_id': instance.originalListingId,
      'expected_price': instance.expectedPrice,
      'pickup_date': instance.pickupDate?.toIso8601String(),
      'notes': instance.notes,
    };
