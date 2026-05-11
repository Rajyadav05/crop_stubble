import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

enum NotificationType {
  listing_approved,
  listing_rejected,
  order_received,
  order_accepted,
  order_rejected,
  logistics_assigned,
  pickup_started,
  delivery_completed,
  payment_processing,
  payment_completed,
  system_alert
}

extension NotificationTypeExtension on NotificationType {
  String get displayName {
    switch (this) {
      case NotificationType.listing_approved:
        return 'Listing Approved';
      case NotificationType.listing_rejected:
        return 'Listing Rejected';
      case NotificationType.order_received:
        return 'Order Received';
      case NotificationType.order_accepted:
        return 'Order Accepted';
      case NotificationType.order_rejected:
        return 'Order Rejected';
      case NotificationType.logistics_assigned:
        return 'Pickup Assigned';
      case NotificationType.pickup_started:
        return 'Pickup Started';
      case NotificationType.delivery_completed:
        return 'Delivery Completed';
      case NotificationType.payment_processing:
        return 'Payment Processing';
      case NotificationType.payment_completed:
        return 'Payment Completed';
      case NotificationType.system_alert:
        return 'System Alert';
    }
  }

  String get category {
    switch (this) {
      case NotificationType.listing_approved:
      case NotificationType.listing_rejected:
        return 'listings';
      case NotificationType.order_received:
      case NotificationType.order_accepted:
      case NotificationType.order_rejected:
        return 'orders';
      case NotificationType.logistics_assigned:
      case NotificationType.pickup_started:
      case NotificationType.delivery_completed:
        return 'logistics';
      case NotificationType.payment_processing:
      case NotificationType.payment_completed:
        return 'payments';
      case NotificationType.system_alert:
        return 'system';
    }
  }
}

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    @JsonKey(name: 'user_id') required String userId,
    required String title,
    required String message,
    @JsonKey(name: 'notification_type') required NotificationType notificationType,
    @JsonKey(name: 'reference_id') String? referenceId,
    @JsonKey(name: 'reference_type') String? referenceType,
    @JsonKey(name: 'is_read') required bool isRead,
    Map<String, dynamic>? metadata,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) => _$NotificationModelFromJson(json);
}
