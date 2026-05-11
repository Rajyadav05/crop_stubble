import 'package:freezed_annotation/freezed_annotation.dart';

part 'listing_image_model.freezed.dart';
part 'listing_image_model.g.dart';

@freezed
class ListingImageModel with _$ListingImageModel {
  const factory ListingImageModel({
    required String id,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'image_url') required String imageUrl,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _ListingImageModel;

  factory ListingImageModel.fromJson(Map<String, dynamic> json) =>
      _$ListingImageModelFromJson(json);
}
