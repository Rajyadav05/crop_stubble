import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/listing_management_provider.dart';
import '../../core/localization/localization_helper.dart';

class ListingStatsHeader extends ConsumerWidget {
  const ListingStatsHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final analyticsAsync = ref.watch(listingAnalyticsProvider);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF0d0d0d)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                context.l10n.myListings,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.analytics_rounded, color: Colors.white),
                onPressed: () => context.push('/listing-analytics'),
                tooltip: 'View Analytics',
              ),
            ],
          ),
          const SizedBox(height: 16),
          analyticsAsync.when(
            data: (stats) => Row(
              children: [
                _StatCard(
                  label: context.l10n.active,
                  value: stats.activeCount.toString(),
                  color: const Color(0xFF00E676),
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: context.l10n.paymentStatusPending, // Will use Pending from payments
                  value: stats.pendingCount.toString(),
                  color: Colors.orangeAccent,
                ),
                const SizedBox(width: 12),
                _StatCard(
                  label: context.l10n.completed, // "Sold" is close to "Completed"
                  value: stats.soldCount.toString(),
                  color: const Color(0xFF40C4FF),
                ),
              ],
            ),
            loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF00E676))),
            error: (e, _) => Text(context.l10n.failedToLoadActivity, style: const TextStyle(color: Colors.white54)),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
