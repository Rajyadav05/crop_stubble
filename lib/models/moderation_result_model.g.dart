// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ModerationResultModelImpl _$$ModerationResultModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ModerationResultModelImpl(
      isApproved: json['isApproved'] as bool,
      actionType: json['actionType'] as String,
      reason: json['reason'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$ModerationResultModelImplToJson(
        _$ModerationResultModelImpl instance) =>
    <String, dynamic>{
      'isApproved': instance.isApproved,
      'actionType': instance.actionType,
      'reason': instance.reason,
      'notes': instance.notes,
    };
