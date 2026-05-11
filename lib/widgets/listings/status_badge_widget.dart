import 'package:flutter/material.dart';
import '../../models/listing_model.dart';

class StatusBadgeWidget extends StatelessWidget {
  final ListingStatus status;

  const StatusBadgeWidget({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    Color color;
    switch (status) {
      case ListingStatus.pending:
        color = Colors.orange;
        break;
      case ListingStatus.approved:
        color = const Color(0xFF00E676);
        break;
      case ListingStatus.rejected:
        color = Colors.redAccent;
        break;
      case ListingStatus.flagged:
        color = const Color(0xFFFFD740);
        break;
      case ListingStatus.sold:
        color = Colors.blueAccent;
        break;
      case ListingStatus.paused:
        color = Colors.grey;
        break;
      case ListingStatus.deleted:
        color = Colors.red;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        status.displayName,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }
}
