// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListingAnalyticsModelImpl _$$ListingAnalyticsModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ListingAnalyticsModelImpl(
      totalListings: (json['total_listings'] as num?)?.toInt() ?? 0,
      activeCount: (json['active_count'] as num?)?.toInt() ?? 0,
      pendingCount: (json['pending_count'] as num?)?.toInt() ?? 0,
      soldCount: (json['sold_count'] as num?)?.toInt() ?? 0,
      pausedCount: (json['paused_count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ListingAnalyticsModelImplToJson(
        _$ListingAnalyticsModelImpl instance) =>
    <String, dynamic>{
      'total_listings': instance.totalListings,
      'active_count': instance.activeCount,
      'pending_count': instance.pendingCount,
      'sold_count': instance.soldCount,
      'paused_count': instance.pausedCount,
    };
