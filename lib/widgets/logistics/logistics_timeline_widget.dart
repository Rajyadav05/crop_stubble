import 'package:flutter/material.dart';
import '../../models/logistics_model.dart';

class LogisticsTimelineWidget extends StatelessWidget {
  final LogisticsStatus currentStatus;

  const LogisticsTimelineWidget({super.key, required this.currentStatus});

  @override
  Widget build(BuildContext context) {
    // We define a logical order of states
    final states = [
      LogisticsStatus.assigned,
      LogisticsStatus.pickup_pending,
      LogisticsStatus.in_transit,
      LogisticsStatus.delivered,
      LogisticsStatus.completed,
    ];

    if (currentStatus == LogisticsStatus.cancelled) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.redAccent.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.redAccent.withValues(alpha: 0.3)),
        ),
        child: const Row(
          children: [
            Icon(Icons.cancel, color: Colors.redAccent),
            SizedBox(width: 12),
            Text(
              'This logistics task was cancelled.',
              style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold),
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
                    color: isCompleted ? const Color(0xFF00E676) : Colors.transparent,
                    border: Border.all(
                      color: isCompleted ? const Color(0xFF00E676) : Colors.white24,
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
                    color: isCompleted && !isCurrent ? const Color(0xFF00E676) : Colors.white24,
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  _getStatusText(status),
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

  String _getStatusText(LogisticsStatus status) {
    switch (status) {
      case LogisticsStatus.assigned:
        return 'Pickup Assigned';
      case LogisticsStatus.pickup_pending:
        return 'Waiting for Pickup';
      case LogisticsStatus.in_transit:
        return 'In Transit';
      case LogisticsStatus.delivered:
        return 'Delivered to Destination';
      case LogisticsStatus.completed:
        return 'Delivery Finalized';
      default:
        return '';
    }
  }
}
