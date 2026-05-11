import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_analytics_model.freezed.dart';
part 'listing_analytics_model.g.dart';

@freezed
class ListingAnalyticsModel with _$ListingAnalyticsModel {
  const factory ListingAnalyticsModel({
    @JsonKey(name: 'total_listings') @Default(0) int totalListings,
    @JsonKey(name: 'active_count') @Default(0) int activeCount,
    @JsonKey(name: 'pending_count') @Default(0) int pendingCount,
    @JsonKey(name: 'sold_count') @Default(0) int soldCount,
    @JsonKey(name: 'paused_count') @Default(0) int pausedCount,
  }) = _ListingAnalyticsModel;

  factory ListingAnalyticsModel.fromJson(Map<String, dynamic> json) =>
      _$ListingAnalyticsModelFromJson(json);
}
