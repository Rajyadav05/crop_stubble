import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/notification_model.dart';
import '../../providers/notifications_provider.dart';

class NotificationDetailsScreen extends ConsumerWidget {
  final NotificationModel notification;

  const NotificationDetailsScreen({super.key, required this.notification});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Auto-mark as read when opened
    if (!notification.isRead) {
      Future.microtask(() => ref.read(notificationActionProvider.notifier).markRead(notification.id));
    }

    final d = notification.createdAt.toLocal();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year} at ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Notification'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () {
              ref.read(notificationActionProvider.notifier).deleteNotification(notification.id);
              context.pop();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Icon
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: _getTypeColor().withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(_getTypeIcon(), color: _getTypeColor(), size: 40),
              ),
            ),
            const SizedBox(height: 24),

            // Title
            Text(
              notification.title,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Category chip
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: _getTypeColor().withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _getTypeColor().withValues(alpha: 0.3)),
                ),
                child: Text(
                  notification.notificationType.displayName,
                  style: TextStyle(color: _getTypeColor(), fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Message
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1a1a1a),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                notification.message,
                style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
              ),
            ),
            const SizedBox(height: 20),

            // Metadata
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1a1a1a),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildRow('Date', formattedDate),
                  if (notification.referenceType != null)
                    _buildRow('Category', notification.referenceType!),
                  if (notification.referenceId != null)
                    _buildRow('Reference', notification.referenceId!.substring(0, notification.referenceId!.length > 12 ? 12 : notification.referenceId!.length) + '...'),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Navigate to reference
            if (notification.referenceType != null && notification.referenceId != null)
              OutlinedButton.icon(
                onPressed: () => _navigateToReference(context),
                icon: Icon(Icons.open_in_new_rounded, color: _getTypeColor()),
                label: Text('View ${notification.referenceType}', style: TextStyle(color: _getTypeColor(), fontWeight: FontWeight.bold)),
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: _getTypeColor()),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _navigateToReference(BuildContext context) {
    switch (notification.referenceType) {
      case 'order':
        context.push('/deals');
        break;
      case 'listing':
        context.push('/my-listings');
        break;
      case 'logistics':
        context.push('/logistics-dashboard');
        break;
      case 'transaction':
        context.push('/earnings');
        break;
      default:
        break;
    }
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

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Flexible(child: Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.end)),
        ],
      ),
    );
  }
}
