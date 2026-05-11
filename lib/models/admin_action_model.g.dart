// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_action_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminActionModelImpl _$$AdminActionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$AdminActionModelImpl(
      id: json['id'] as String,
      adminId: json['admin_id'] as String,
      listingId: json['listing_id'] as String,
      actionType: json['action_type'] as String,
      reason: json['reason'] as String?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$AdminActionModelImplToJson(
        _$AdminActionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'admin_id': instance.adminId,
      'listing_id': instance.listingId,
      'action_type': instance.actionType,
      'reason': instance.reason,
      'notes': instance.notes,
      'created_at': instance.createdAt.toIso8601String(),
    };
