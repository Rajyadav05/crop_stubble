// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_management_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ListingManagementStateImpl _$$ListingManagementStateImplFromJson(
        Map<String, dynamic> json) =>
    _$ListingManagementStateImpl(
      filter: $enumDecodeNullable(_$ListingFilterEnumMap, json['filter']) ??
          ListingFilter.all,
      sort: $enumDecodeNullable(_$ListingSortEnumMap, json['sort']) ??
          ListingSort.newest,
      searchQuery: json['searchQuery'] as String? ?? '',
    );

Map<String, dynamic> _$$ListingManagementStateImplToJson(
        _$ListingManagementStateImpl instance) =>
    <String, dynamic>{
      'filter': _$ListingFilterEnumMap[instance.filter]!,
      'sort': _$ListingSortEnumMap[instance.sort]!,
      'searchQuery': instance.searchQuery,
    };

const _$ListingFilterEnumMap = {
  ListingFilter.all: 'all',
  ListingFilter.approved: 'approved',
  ListingFilter.pending: 'pending',
  ListingFilter.paused: 'paused',
  ListingFilter.sold: 'sold',
  ListingFilter.rejected: 'rejected',
  ListingFilter.flagged: 'flagged',
};

const _$ListingSortEnumMap = {
  ListingSort.newest: 'newest',
  ListingSort.oldest: 'oldest',
  ListingSort.priceHigh: 'priceHigh',
  ListingSort.priceLow: 'priceLow',
};
