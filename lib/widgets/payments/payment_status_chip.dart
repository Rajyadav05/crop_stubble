import 'package:flutter/material.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/transaction_model.dart';

class PaymentStatusChip extends StatelessWidget {
  final PaymentStatus status;

  const PaymentStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Color statusColor;
    switch (status) {
      case PaymentStatus.pending:
        statusColor = Colors.orangeAccent;
        break;
      case PaymentStatus.processing:
        statusColor = const Color(0xFF40C4FF);
        break;
      case PaymentStatus.completed:
        statusColor = const Color(0xFF00E676);
        break;
      case PaymentStatus.failed:
        statusColor = Colors.redAccent;
        break;
      case PaymentStatus.cancelled:
        statusColor = Colors.grey;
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

  String _statusLabel(dynamic l10n, PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pending:
        return l10n.paymentStatusPending;
      case PaymentStatus.processing:
        return l10n.paymentStatusProcessing;
      case PaymentStatus.completed:
        return l10n.paymentStatusCompleted;
      case PaymentStatus.failed:
        return l10n.paymentStatusFailed;
      case PaymentStatus.cancelled:
        return l10n.paymentStatusCancelled;
    }
  }
}
