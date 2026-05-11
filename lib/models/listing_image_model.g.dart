// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_image_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListingImageModelImpl _$$ListingImageModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListingImageModelImpl(
      id: json['id'] as String,
      listingId: json['listing_id'] as String,
      imageUrl: json['image_url'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ListingImageModelImplToJson(
        _$ListingImageModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'listing_id': instance.listingId,
      'image_url': instance.imageUrl,
      'created_at': instance.createdAt.toIso8601String(),
    };
