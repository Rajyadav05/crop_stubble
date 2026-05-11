import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_model.freezed.dart';
part 'listing_model.g.dart';

enum ListingStatus {
  @JsonValue('pending')
  pending,
  @JsonValue('approved')
  approved,
  @JsonValue('rejected')
  rejected,
  @JsonValue('flagged')
  flagged,
  @JsonValue('sold')
  sold,
  @JsonValue('paused')
  paused,
  @JsonValue('deleted')
  deleted;

  String get displayName {
    switch (this) {
      case ListingStatus.pending:
        return 'Pending';
      case ListingStatus.approved:
        return 'Approved';
      case ListingStatus.rejected:
        return 'Rejected';
      case ListingStatus.flagged:
        return 'Flagged';
      case ListingStatus.sold:
        return 'Sold';
      case ListingStatus.paused:
        return 'Paused';
      case ListingStatus.deleted:
        return 'Deleted';
    }
  }
}

@freezed
class ListingModel with _$ListingModel {
  const factory ListingModel({
    required String id,
    @JsonKey(name: 'farmer_id') required String farmerId,
    @JsonKey(name: 'field_id') required String fieldId,
    @JsonKey(name: 'crop_type') required String cropType,
    @JsonKey(name: 'biomass_type') String? biomassType,
    @JsonKey(name: 'residue_quantity') required double residueQuantity,
    @JsonKey(name: 'moisture_level') double? moistureLevel,
    @JsonKey(name: 'expected_price') required double expectedPrice,
    @JsonKey(name: 'estimated_market_price') required double estimatedMarketPrice,
    @JsonKey(name: 'status') @Default(ListingStatus.pending) ListingStatus status,
    @JsonKey(name: 'pickup_date') DateTime? pickupDate,
    @JsonKey(name: 'harvest_date') DateTime? harvestDate,
    @JsonKey(name: 'storage_availability') @Default(false) bool storageAvailability,
    String? notes,
    @JsonKey(name: 'deleted_at') DateTime? deletedAt,
    @JsonKey(name: 'paused_at') DateTime? pausedAt,
    @JsonKey(name: 'relisted_from_id') String? relistedFromId,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'updated_at') required DateTime updatedAt,
  }) = _ListingModel;

  factory ListingModel.fromJson(Map<String, dynamic> json) =>
      _$ListingModelFromJson(json);
}
