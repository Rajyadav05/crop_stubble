import 'package:freezed_annotation/freezed_annotation.dart';

part 'relist_model.freezed.dart';
part 'relist_model.g.dart';

@freezed
class RelistModel with _$RelistModel {
  const factory RelistModel({
    @JsonKey(name: 'original_listing_id') required String originalListingId,
    @JsonKey(name: 'expected_price') required double expectedPrice,
    @JsonKey(name: 'pickup_date') DateTime? pickupDate,
    String? notes,
  }) = _RelistModel;

  factory RelistModel.fromJson(Map<String, dynamic> json) =>
      _$RelistModelFromJson(json);
}
