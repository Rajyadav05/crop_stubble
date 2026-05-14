import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/localization/localization_helper.dart';
import '../../providers/listing_management_provider.dart';
import '../../widgets/listings/farmer_listing_card.dart';
import '../../widgets/listings/listing_filter_bar.dart';

class MyListingsScreen extends ConsumerWidget {
  const MyListingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final listingsAsync = ref.watch(filteredSortedListingsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(l10n.myListings,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: TextField(
              onChanged: (value) =>
                  ref.read(listingSearchQueryProvider.notifier).state = value,
              decoration: InputDecoration(
                hintText: l10n.searchByCropOrId,
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1a1a1a),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),

          // Filters
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8.0),
            child: ListingFilterBar(),
          ),
          const SizedBox(height: 8),

          // List
          Expanded(
            child: listingsAsync.when(
              loading: () => _buildShimmerLoader(),
              error: (e, _) => _buildErrorState(
                context,
                e.toString(),
                () => ref.invalidate(rawMyListingsProvider),
              ),
              data: (listings) {
                if (listings.isEmpty) {
                  return _buildEmptyState(context);
                }

                return RefreshIndicator(
                  color: const Color(0xFF00E676),
                  backgroundColor: const Color(0xFF1a1a1a),
                  onRefresh: () async {
                    ref.invalidate(rawMyListingsProvider);
                    ref.invalidate(listingAnalyticsProvider);
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
                    itemCount: listings.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return FarmerListingCard(listing: listings[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/create-listing'),
        backgroundColor: const Color(0xFF00E676),
        foregroundColor: Colors.black,
        elevation: 8,
        icon: const Icon(Icons.add),
        label: Text(l10n.createListing,
            style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final l10n = context.l10n;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1a1a1a),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.inventory_2_outlined,
                size: 64, color: Color(0xFF00E676)),
          ),
          const SizedBox(height: 24),
          Text(l10n.noListingsFound,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(l10n.youDontHaveAnyActiveListingsYet,
              style: const TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }

  Widget _buildErrorState(
      BuildContext context, String error, VoidCallback onRetry) {
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded,
                color: Colors.redAccent, size: 48),
            const SizedBox(height: 16),
            Text(l10n.failedToLoadListings,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(error,
                style: const TextStyle(color: Colors.white54, fontSize: 13),
                textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, color: Colors.white),
              label:
                  Text(l10n.retry, style: const TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShimmerLoader() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          height: 160,
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: const Color(0xFF1a1a1a),
            borderRadius: BorderRadius.circular(16),
          ),
        );
      },
    );
  }
}
