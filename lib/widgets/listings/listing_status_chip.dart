import 'package:flutter/material.dart';
import '../../models/listing_model.dart';

class ListingStatusChip extends StatelessWidget {
  final ListingStatus status;

  const ListingStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (status) {
      case ListingStatus.approved:
        statusColor = const Color(0xFF00E676);
        break;
      case ListingStatus.rejected:
        statusColor = Colors.redAccent;
        break;
      case ListingStatus.sold:
        statusColor = const Color(0xFF40C4FF);
        break;
      case ListingStatus.flagged:
        statusColor = const Color(0xFFFFD740);
        break;
      case ListingStatus.pending:
        statusColor = Colors.orangeAccent;
        break;
      case ListingStatus.paused:
        statusColor = Colors.grey;
        break;
      case ListingStatus.deleted:
        statusColor = Colors.red;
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
        status.displayName,
        style: TextStyle(
          color: statusColor,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
