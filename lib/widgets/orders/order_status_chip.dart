import 'package:flutter/material.dart';
import '../../models/order_model.dart';

class OrderStatusChip extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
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

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: statusColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        status.displayName.toUpperCase(),
        style: TextStyle(
          color: statusColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
