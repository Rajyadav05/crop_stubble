import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_action_model.freezed.dart';
part 'admin_action_model.g.dart';

@freezed
class AdminActionModel with _$AdminActionModel {
  const factory AdminActionModel({
    required String id,
    @JsonKey(name: 'admin_id') required String adminId,
    @JsonKey(name: 'listing_id') required String listingId,
    @JsonKey(name: 'action_type') required String actionType,
    String? reason,
    String? notes,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _AdminActionModel;

  factory AdminActionModel.fromJson(Map<String, dynamic> json) =>
      _$AdminActionModelFromJson(json);
}
