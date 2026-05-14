import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/fields_notifier.dart';
import '../core/localization/localization_helper.dart';

class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => const FilterBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FieldsNotifier>(
      builder: (context, notifier, _) {
        final crops = notifier.availableCrops;

        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF1a1a2e),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xFF4CAF50).withValues(alpha: 0.3),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.filter_list_rounded, color: Color(0xFF69F0AE)),
                      SizedBox(width: 8),
                      Text(
                        context.l10n.filterFields,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  if (notifier.cropFilter != null || notifier.sortOrder != 'Newest')
                    TextButton(
                      onPressed: () {
                        notifier.setCropFilter(null);
                        notifier.setSortOrder('Newest');
                      },
                      child: Text(
                        context.l10n.clearAll,
                        style: const TextStyle(color: Colors.redAccent),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                context.l10n.sortByDate,
                style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'Newest',
                    label: Text(context.l10n.newestFirst),
                    icon: const Icon(Icons.arrow_downward_rounded),
                  ),
                  ButtonSegment(
                    value: 'Oldest',
                    label: Text(context.l10n.oldestFirst),
                    icon: const Icon(Icons.arrow_upward_rounded),
                  ),
                ],
                selected: {notifier.sortOrder},
                onSelectionChanged: (Set<String> newSelection) {
                  notifier.setSortOrder(newSelection.first);
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                      if (states.contains(WidgetState.selected)) {
                        return const Color(0xFF2E7D32);
                      }
                      return Colors.white.withValues(alpha: 0.05);
                    },
                  ),
                  foregroundColor: WidgetStateProperty.resolveWith<Color>(
                    (Set<WidgetState> states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.white;
                      }
                      return Colors.white70;
                    },
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                context.l10n.cropTypeFilter,
                style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              if (crops.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Text(
                    context.l10n.noCropTypesAvailable,
                    style: const TextStyle(color: Colors.white54, fontStyle: FontStyle.italic),
                  ),
                )
              else
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: crops.map((crop) {
                    final isSelected = notifier.cropFilter == crop;
                    return FilterChip(
                      label: Text(crop),
                      selected: isSelected,
                      onSelected: (selected) {
                        notifier.setCropFilter(selected ? crop : null);
                      },
                      selectedColor: const Color(0xFF2E7D32),
                      checkmarkColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.white70,
                      ),
                      backgroundColor: Colors.white.withValues(alpha: 0.05),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF4CAF50)
                            : Colors.transparent,
                      ),
                    );
                  }).toList(),
                ),
              const SizedBox(height: 32),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D32),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(context.l10n.applyFilters,
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
