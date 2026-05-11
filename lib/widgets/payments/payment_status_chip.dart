import 'package:flutter/material.dart';
import '../../models/transaction_model.dart';

class PaymentStatusChip extends StatelessWidget {
  final PaymentStatus status;

  const PaymentStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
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
