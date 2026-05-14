import 'package:flutter/material.dart';
import '../../models/order_model.dart';
import '../../core/localization/localization_helper.dart';

class OrderStatusChip extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Color statusColor;
    switch (status) {
      case OrderStatus.requested:
        statusColor = Colors.orangeAccent;
        break;
      case OrderStatus.accepted:
        statusColor = const Color(0xFF00E676);
        break;
      case OrderStatus.rejected:
        statusColor = Colors.redAccent;
        break;
      case OrderStatus.pickup_pending:
        statusColor = const Color(0xFF40C4FF);
        break;
      case OrderStatus.completed:
        statusColor = const Color(0xFFE040FB);
        break;
    }

    String statusText;
    switch (status) {
      case OrderStatus.requested:
        statusText = l10n.statusRequested;
        break;
      case OrderStatus.accepted:
        statusText = l10n.statusAccepted;
        break;
      case OrderStatus.rejected:
        statusText = l10n.statusRejected;
        break;
      case OrderStatus.pickup_pending:
        statusText = l10n.statusPickupPending;
        break;
      case OrderStatus.completed:
        statusText = l10n.statusCompleted;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        statusText.toUpperCase(),
        style: TextStyle(
          color: statusColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
