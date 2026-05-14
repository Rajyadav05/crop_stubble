import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/notification_model.dart';

class NotificationCardWidget extends StatelessWidget {
  final NotificationModel notification;
  final VoidCallback? onDismiss;

  const NotificationCardWidget(
      {super.key, required this.notification, this.onDismiss});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final d = notification.createdAt.toLocal();
    final now = DateTime.now();
    String timeAgo;
    final diff = now.difference(d);
    if (diff.inMinutes < 1) {
      timeAgo = l10n.justNow;
    } else if (diff.inMinutes < 60) {
      timeAgo = l10n.minutesAgo(diff.inMinutes);
    } else if (diff.inHours < 24) {
      timeAgo = l10n.hoursAgo(diff.inHours);
    } else {
      timeAgo = l10n.daysAgo(diff.inDays);
    }

    return Dismissible(
      key: Key(notification.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss?.call(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.redAccent),
      ),
      child: InkWell(
        onTap: () => context.push('/notification-details', extra: notification),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: notification.isRead
                ? const Color(0xFF1a1a1a)
                : const Color(0xFF1a2a1a),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: notification.isRead
                  ? Colors.white12
                  : const Color(0xFF00E676).withValues(alpha: 0.3),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _getTypeColor().withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(_getTypeIcon(), color: _getTypeColor(), size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: notification.isRead
                                  ? FontWeight.normal
                                  : FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (!notification.isRead)
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF00E676),
                              shape: BoxShape.circle,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      notification.message,
                      style:
                          const TextStyle(color: Colors.white54, fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(timeAgo,
                        style: const TextStyle(
                            color: Colors.white38, fontSize: 11)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getTypeColor() {
    switch (notification.notificationType.category) {
      case 'listings':
        return const Color(0xFFFF6E40);
      case 'orders':
        return const Color(0xFFE040FB);
      case 'logistics':
        return const Color(0xFF40C4FF);
      case 'payments':
        return const Color(0xFF69F0AE);
      default:
        return Colors.orangeAccent;
    }
  }

  IconData _getTypeIcon() {
    switch (notification.notificationType) {
      case NotificationType.listing_approved:
        return Icons.check_circle_outline;
      case NotificationType.listing_rejected:
        return Icons.cancel_outlined;
      case NotificationType.order_received:
        return Icons.shopping_bag_outlined;
      case NotificationType.order_accepted:
        return Icons.handshake_outlined;
      case NotificationType.order_rejected:
        return Icons.block;
      case NotificationType.logistics_assigned:
        return Icons.local_shipping_outlined;
      case NotificationType.pickup_started:
        return Icons.airport_shuttle_rounded;
      case NotificationType.delivery_completed:
        return Icons.where_to_vote_rounded;
      case NotificationType.payment_processing:
        return Icons.hourglass_empty_rounded;
      case NotificationType.payment_completed:
        return Icons.account_balance_wallet_rounded;
      case NotificationType.system_alert:
        return Icons.info_outline;
    }
  }
}
