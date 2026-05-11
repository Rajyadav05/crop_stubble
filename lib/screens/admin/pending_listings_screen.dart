import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/listing_model.dart';
import '../../providers/admin_provider.dart';
import '../../widgets/admin/admin_listing_card_widget.dart';

class PendingListingsScreen extends ConsumerStatefulWidget {
  const PendingListingsScreen({super.key});

  @override
  ConsumerState<PendingListingsScreen> createState() =>
      _PendingListingsScreenState();
}

class _PendingListingsScreenState
    extends ConsumerState<PendingListingsScreen> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final listingsAsync = ref.watch(pendingListingsProvider);

    return Column(
      children: [
        // Search bar
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => setState(() => _search = v.toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Search by crop, ID...',
              hintStyle: const TextStyle(color: Colors.white24),
              prefixIcon:
                  const Icon(Icons.search_rounded, color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF1a1a1a),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        // Listing count badge
        listingsAsync.when(
          data: (listings) {
            final filtered = _filter(listings);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.orangeAccent.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${filtered.length} pending',
                      style: const TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            );
          },
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
        ),
        // List
        Expanded(
          child: listingsAsync.when(
            loading: () => const Center(
                child:
                    CircularProgressIndicator(color: Color(0xFF00E676))),
            error: (e, _) => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline_rounded,
                      color: Colors.redAccent, size: 48),
                  const SizedBox(height: 12),
                  Text('Error: $e',
                      style: const TextStyle(color: Colors.white54),
                      textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(pendingListingsProvider),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            data: (listings) {
              final filtered = _filter(listings);
              if (filtered.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.task_alt_rounded,
                          color: Colors.white24, size: 64),
                      SizedBox(height: 16),
                      Text('All clear! No pending listings.',
                          style: TextStyle(
                              color: Colors.white54, fontSize: 16)),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                color: const Color(0xFF00E676),
                onRefresh: () async =>
                    ref.invalidate(pendingListingsProvider),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (ctx, i) => AdminListingCardWidget(
                    listing: filtered[i],
                    onTap: () => context.push(
                      '/admin/review',
                      extra: filtered[i],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  List<ListingModel> _filter(List<ListingModel> listings) {
    if (_search.isEmpty) return listings;
    return listings
        .where((l) =>
            l.cropType.toLowerCase().contains(_search) ||
            l.id.toLowerCase().contains(_search))
        .toList();
  }
}
