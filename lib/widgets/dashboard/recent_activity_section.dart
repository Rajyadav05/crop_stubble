import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/dashboard_models.dart';

class RecentActivitySection extends StatelessWidget {
  final List<RecentActivityItem> activities;

  const RecentActivitySection({super.key, required this.activities});

  @override
  Widget build(BuildContext context) {
    if (activities.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {}, 
                child: const Text(
                  'View All',
                  style: TextStyle(color: Color(0xFF69F0AE)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: activities.length,
            itemBuilder: (context, index) {
              final act = activities[index];
              return _ActivityTile(activity: act);
            },
          ),
        ],
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  final RecentActivityItem activity;

  const _ActivityTile({required this.activity});

  IconData _getIcon() {
    switch (activity.type) {
      case 'transaction':
      case 'payment':
        return Icons.currency_rupee_rounded;
      case 'listing':
        return Icons.inventory_2_rounded;
      case 'order':
        return Icons.shopping_bag_rounded;
      case 'logistics':
        return Icons.local_shipping_rounded;
      case 'notification':
      default:
        return Icons.notifications_rounded;
    }
  }

  Color _getColor() {
    switch (activity.type) {
      case 'transaction':
      case 'payment':
        return const Color(0xFF69F0AE);
      case 'listing':
        return const Color(0xFFFFD740);
      case 'order':
        return const Color(0xFF40C4FF);
      case 'logistics':
        return const Color(0xFFB388FF);
      case 'notification':
      default:
        return Colors.white70;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: _getColor().withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(_getIcon(), color: _getColor(), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  activity.subtitle,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                activity.status,
                style: TextStyle(
                  color: activity.type == 'transaction' ? const Color(0xFF69F0AE) : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _formatDate(activity.date),
                style: const TextStyle(color: Colors.white38, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    if (difference.inDays == 0) {
      return DateFormat.jm().format(date); // e.g. 5:30 PM
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return DateFormat.MMMd().format(date); // e.g. Jan 15
    }
  }
}
