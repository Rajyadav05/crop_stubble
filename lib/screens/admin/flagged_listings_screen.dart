import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/listing_model.dart';
import '../../providers/admin_provider.dart';
import '../../widgets/admin/admin_listing_card_widget.dart';

class FlaggedListingsScreen extends ConsumerStatefulWidget {
  const FlaggedListingsScreen({super.key});

  @override
  ConsumerState<FlaggedListingsScreen> createState() =>
      _FlaggedListingsScreenState();
}

class _FlaggedListingsScreenState
    extends ConsumerState<FlaggedListingsScreen> {
  String _search = '';

  @override
  Widget build(BuildContext context) {
    final listingsAsync = ref.watch(flaggedListingsProvider);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            style: const TextStyle(color: Colors.white),
            onChanged: (v) => setState(() => _search = v.toLowerCase()),
            decoration: InputDecoration(
              hintText: 'Search flagged listings...',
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
        listingsAsync.when(
          data: (listings) {
            final filtered = _filter(listings);
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD740).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${filtered.length} flagged',
                      style: const TextStyle(
                          color: Color(0xFFFFD740),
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
        Expanded(
          child: listingsAsync.when(
            loading: () => const Center(
                child:
                    CircularProgressIndicator(color: Color(0xFFFFD740))),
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
                    onPressed: () => ref.invalidate(flaggedListingsProvider),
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
                      Icon(Icons.flag_rounded,
                          color: Colors.white24, size: 64),
                      SizedBox(height: 16),
                      Text('No flagged listings.',
                          style: TextStyle(
                              color: Colors.white54, fontSize: 16)),
                    ],
                  ),
                );
              }
              return RefreshIndicator(
                color: const Color(0xFFFFD740),
                onRefresh: () async =>
                    ref.invalidate(flaggedListingsProvider),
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
