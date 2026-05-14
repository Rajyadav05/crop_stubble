import 'package:flutter/material.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/logistics_model.dart';

class LogisticsStatusChip extends StatelessWidget {
  final LogisticsStatus status;

  const LogisticsStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Color statusColor;
    switch (status) {
      case LogisticsStatus.assigned:
        statusColor = Colors.orangeAccent;
        break;
      case LogisticsStatus.pickup_pending:
        statusColor = const Color(0xFF40C4FF); // Light Blue
        break;
      case LogisticsStatus.in_transit:
        statusColor = const Color(0xFFE040FB); // Purple
        break;
      case LogisticsStatus.delivered:
        statusColor = const Color(0xFF69F0AE); // Light Green
        break;
      case LogisticsStatus.completed:
        statusColor = const Color(0xFF00E676); // Green
        break;
      case LogisticsStatus.cancelled:
        statusColor = Colors.redAccent;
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
        _statusLabel(l10n, status).toUpperCase(),
        style: TextStyle(
          color: statusColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _statusLabel(dynamic l10n, LogisticsStatus status) {
    switch (status) {
      case LogisticsStatus.assigned:
        return l10n.logisticsStatusAssigned;
      case LogisticsStatus.pickup_pending:
        return l10n.logisticsStatusPickupPending;
      case LogisticsStatus.in_transit:
        return l10n.logisticsStatusInTransit;
      case LogisticsStatus.delivered:
        return l10n.logisticsStatusDelivered;
      case LogisticsStatus.completed:
        return l10n.logisticsStatusCompleted;
      case LogisticsStatus.cancelled:
        return l10n.logisticsStatusCancelled;
    }
  }
}
