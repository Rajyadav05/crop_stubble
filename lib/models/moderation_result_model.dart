import 'package:freezed_annotation/freezed_annotation.dart';

part 'moderation_result_model.freezed.dart';
part 'moderation_result_model.g.dart';

@freezed
class ModerationResultModel with _$ModerationResultModel {
  const factory ModerationResultModel({
    required bool isApproved,
    required String actionType,
    String? reason,
    String? notes,
  }) = _ModerationResultModel;

  factory ModerationResultModel.fromJson(Map<String, dynamic> json) =>
      _$ModerationResultModelFromJson(json);
}
