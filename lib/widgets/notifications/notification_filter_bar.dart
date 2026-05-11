import 'package:flutter/material.dart';

class NotificationFilterBar extends StatelessWidget {
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const NotificationFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  static const filters = ['all', 'unread', 'listings', 'orders', 'logistics', 'payments', 'system'];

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
              label: Text(_getLabel(f)),
              selected: isSelected,
              onSelected: (_) => onFilterChanged(f),
              selectedColor: const Color(0xFF00E676).withValues(alpha: 0.2),
              checkmarkColor: const Color(0xFF00E676),
              labelStyle: TextStyle(
                color: isSelected ? const Color(0xFF00E676) : Colors.white54,
                fontSize: 13,
              ),
              backgroundColor: const Color(0xFF1a1a1a),
              side: BorderSide(color: isSelected ? const Color(0xFF00E676) : Colors.white24),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getLabel(String filter) {
    switch (filter) {
      case 'all':
        return 'All';
      case 'unread':
        return 'Unread';
      case 'listings':
        return 'Listings';
      case 'orders':
        return 'Orders';
      case 'logistics':
        return 'Logistics';
      case 'payments':
        return 'Payments';
      case 'system':
        return 'System';
      default:
        return filter;
    }
  }
}
