// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationModelImpl(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      title: json['title'] as String,
      message: json['message'] as String,
      notificationType:
          $enumDecode(_$NotificationTypeEnumMap, json['notification_type']),
      referenceId: json['reference_id'] as String?,
      referenceType: json['reference_type'] as String?,
      isRead: json['is_read'] as bool,
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$NotificationModelImplToJson(
        _$NotificationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'title': instance.title,
      'message': instance.message,
      'notification_type':
          _$NotificationTypeEnumMap[instance.notificationType]!,
      'reference_id': instance.referenceId,
      'reference_type': instance.referenceType,
      'is_read': instance.isRead,
      'metadata': instance.metadata,
      'created_at': instance.createdAt.toIso8601String(),
    };

const _$NotificationTypeEnumMap = {
  NotificationType.listing_approved: 'listing_approved',
  NotificationType.listing_rejected: 'listing_rejected',
  NotificationType.order_received: 'order_received',
  NotificationType.order_accepted: 'order_accepted',
  NotificationType.order_rejected: 'order_rejected',
  NotificationType.logistics_assigned: 'logistics_assigned',
  NotificationType.pickup_started: 'pickup_started',
  NotificationType.delivery_completed: 'delivery_completed',
  NotificationType.payment_processing: 'payment_processing',
  NotificationType.payment_completed: 'payment_completed',
  NotificationType.system_alert: 'system_alert',
};
