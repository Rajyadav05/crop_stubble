import 'package:flutter/material.dart';
import '../../core/localization/localization_helper.dart';

class NotificationFilterBar extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const NotificationFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  static const filters = [
    'all',
    'unread',
    'listings',
    'orders',
    'logistics',
    'payments',
    'system'
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: filters.map((f) {
          final isSelected = selectedFilter == f;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(_getLabel(context, f)),
              selected: isSelected,
              onSelected: (_) => onFilterChanged(f),
              selectedColor: const Color(0xFF00E676).withValues(alpha: 0.2),
              checkmarkColor: const Color(0xFF00E676),
              labelStyle: TextStyle(
                color: isSelected ? const Color(0xFF00E676) : Colors.white54,
                fontSize: 13,
              ),
              backgroundColor: const Color(0xFF1a1a1a),
              side: BorderSide(
                  color: isSelected ? const Color(0xFF00E676) : Colors.white24),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getLabel(BuildContext context, String filter) {
    final l10n = context.l10n;
    switch (filter) {
      case 'all':
        return l10n.all;
      case 'unread':
        return l10n.unread;
      case 'listings':
        return l10n.listingAlerts;
      case 'orders':
        return l10n.orderAlerts;
      case 'logistics':
        return l10n.logisticsAlerts;
      case 'payments':
        return l10n.paymentAlerts;
      case 'system':
        return l10n.systemAlerts;
      default:
        return filter;
    }
  }
}
