import 'package:flutter/material.dart';
import '../../models/transaction_model.dart';

class SettlementTimelineWidget extends StatelessWidget {
  final PaymentStatus currentStatus;

  const SettlementTimelineWidget({super.key, required this.currentStatus});

  @override
  Widget build(BuildContext context) {
    final states = [
      PaymentStatus.pending,
      PaymentStatus.processing,
      PaymentStatus.completed,
    ];

    if (currentStatus == PaymentStatus.failed || currentStatus == PaymentStatus.cancelled) {
      final isFailed = currentStatus == PaymentStatus.failed;
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.redAccent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
        ),
        child: Row(
          children: [
            Icon(isFailed ? Icons.error_outline : Icons.cancel, color: Colors.redAccent),
            const SizedBox(width: 12),
            Text(
              isFailed ? 'Settlement failed. Retry required.' : 'This payment was cancelled.',
              style: const TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    }

    final currentIndex = states.indexOf(currentStatus);

    return Column(
      children: List.generate(states.length, (index) {
        final status = states[index];
        final isCompleted = index <= currentIndex;
        final isCurrent = index == currentIndex;

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted ? const Color(0xFF69F0AE) : Colors.transparent,
                    border: Border.all(
                      color: isCompleted ? const Color(0xFF69F0AE) : Colors.white24,
                      width: 2,
                    ),
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check, size: 16, color: Colors.black87)
                      : null,
                ),
                if (index < states.length - 1)
                  Container(
                    width: 2,
                    height: 30,
                    color: isCompleted && !isCurrent ? const Color(0xFF69F0AE) : Colors.white24,
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  _getLabel(status),
                  style: TextStyle(
                    color: isCurrent ? Colors.white : (isCompleted ? Colors.white70 : Colors.white38),
                    fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  String _getLabel(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.pending:
        return 'Awaiting Settlement';
      case PaymentStatus.processing:
        return 'Settlement Processing';
      case PaymentStatus.completed:
        return 'Payment Completed';
      default:
        return '';
    }
  }
}
