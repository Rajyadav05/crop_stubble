import 'package:flutter/material.dart';
import '../../models/listing_model.dart';

class VerificationStatusBadge extends StatelessWidget {
  final ListingStatus status;
  final bool large;

  const VerificationStatusBadge({
    super.key,
    required this.status,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final (color, icon) = _statusStyle(status);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 14 : 10,
        vertical: large ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: large ? 16 : 12, color: color),
          const SizedBox(width: 6),
          Text(
            status.displayName.toUpperCase(),
            style: TextStyle(
              color: color,
              fontSize: large ? 13 : 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }

  (Color, IconData) _statusStyle(ListingStatus s) {
    switch (s) {
      case ListingStatus.pending:
        return (Colors.orangeAccent, Icons.hourglass_empty_rounded);
      case ListingStatus.approved:
        return (const Color(0xFF00E676), Icons.check_circle_outline_rounded);
      case ListingStatus.rejected:
        return (Colors.redAccent, Icons.cancel_outlined);
      case ListingStatus.flagged:
        return (const Color(0xFFFFD740), Icons.flag_rounded);
      case ListingStatus.sold:
        return (const Color(0xFF40C4FF), Icons.sell_rounded);
      case ListingStatus.paused:
        return (Colors.grey, Icons.pause_circle_outline_rounded);
      case ListingStatus.deleted:
        return (Colors.red, Icons.delete_outline_rounded);
    }
  }
}
