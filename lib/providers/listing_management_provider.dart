import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';
import '../models/listing_management_model.dart';
import '../models/listing_analytics_model.dart';
import '../models/relist_model.dart';
import '../repositories/listing_management_repository.dart';
import 'auth_provider.dart';
import 'farmer_profile_provider.dart';

// ── Repositories ─────────────────────────────────────────────────────────────

final listingManagementRepositoryProvider = Provider<ListingManagementRepository>((ref) {
  return ListingManagementRepository(Supabase.instance.client);
});

// ── Filters & Sorting State ──────────────────────────────────────────────────

final listingFilterProvider = StateProvider<ListingFilter>((ref) => ListingFilter.all);
final listingSortProvider = StateProvider<ListingSort>((ref) => ListingSort.newest);
final listingSearchQueryProvider = StateProvider<String>((ref) => '');

// ── Raw Listings Fetcher ─────────────────────────────────────────────────────

final rawMyListingsProvider = FutureProvider<List<ListingModel>>((ref) async {
  final user = ref.read(currentUserProvider);
  if (user == null) return [];
  
  final farmerId = user['id'] as String?;
  if (farmerId == null || farmerId.isEmpty) return [];
  
  final repo = ref.watch(listingManagementRepositoryProvider);
  return repo.fetchMyListings(farmerId);
});

// ── Analytics Fetcher ────────────────────────────────────────────────────────

final listingAnalyticsProvider = FutureProvider<ListingAnalyticsModel>((ref) async {
  final user = ref.read(currentUserProvider);
  if (user == null) return const ListingAnalyticsModel();
  
  final farmerId = user['id'] as String?;
  if (farmerId == null || farmerId.isEmpty) return const ListingAnalyticsModel();
  
  final repo = ref.watch(listingManagementRepositoryProvider);
  return repo.fetchListingAnalytics(farmerId);
});

// ── Filtered & Sorted Listings ───────────────────────────────────────────────

final filteredSortedListingsProvider = Provider<AsyncValue<List<ListingModel>>>((ref) {
  final rawAsync = ref.watch(rawMyListingsProvider);
  final filter = ref.watch(listingFilterProvider);
  final sort = ref.watch(listingSortProvider);
  final searchQuery = ref.watch(listingSearchQueryProvider).toLowerCase();
  
  // Fetch farmer profile for village/state search logic
  final user = ref.watch(currentUserProvider);
  final profileAsync = ref.watch(farmerProfileProvider);
  final farmer = profileAsync.valueOrNull;

  return rawAsync.whenData((listings) {
    // 1. Filter by Status
    var result = listings.where((listing) {
      if (filter == ListingFilter.all) return true;
      if (filter == ListingFilter.approved && listing.status == ListingStatus.approved) return true;
      if (filter == ListingFilter.pending && listing.status == ListingStatus.pending) return true;
      if (filter == ListingFilter.paused && listing.status == ListingStatus.paused) return true;
      if (filter == ListingFilter.sold && listing.status == ListingStatus.sold) return true;
      if (filter == ListingFilter.rejected && listing.status == ListingStatus.rejected) return true;
      if (filter == ListingFilter.flagged && listing.status == ListingStatus.flagged) return true;
      return false;
    }).toList();

    // 2. Filter by Search Query
    if (searchQuery.isNotEmpty) {
      result = result.where((listing) {
        final matchesCrop = listing.cropType.toLowerCase().contains(searchQuery);
        final matchesId = listing.id.toLowerCase().contains(searchQuery);
        
        // Village/State Search Logic (Joined from Farmer Profile)
        final village = farmer?.villageAddress?.toLowerCase() ?? '';
        final state = farmer?.state?.toLowerCase() ?? '';
        final matchesVillage = village.contains(searchQuery) || state.contains(searchQuery);
        
        return matchesCrop || matchesId || matchesVillage;
      }).toList();
    }

    // 3. Sort
    result.sort((a, b) {
      switch (sort) {
        case ListingSort.newest:
          return b.createdAt.compareTo(a.createdAt);
        case ListingSort.oldest:
          return a.createdAt.compareTo(b.createdAt);
        case ListingSort.priceHigh:
          return b.expectedPrice.compareTo(a.expectedPrice);
        case ListingSort.priceLow:
          return a.expectedPrice.compareTo(b.expectedPrice);
      }
    });

    return result;
  });
});

// ── Actions Notifier ─────────────────────────────────────────────────────────

class ListingActionState {
  final bool isLoading;
  final String? error;
  ListingActionState({this.isLoading = false, this.error});
}

class ListingActionNotifier extends StateNotifier<ListingActionState> {
  final ListingManagementRepository _repository;
  final Ref _ref;

  ListingActionNotifier(this._repository, this._ref) : super(ListingActionState());

  Future<bool> pauseListing(String listingId) async {
    state = ListingActionState(isLoading: true);
    try {
      await _repository.pauseListing(listingId);
      _refresh();
      state = ListingActionState(isLoading: false);
      return true;
    } catch (e) {
      state = ListingActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> resumeListing(String listingId) async {
    state = ListingActionState(isLoading: true);
    try {
      await _repository.resumeListing(listingId);
      _refresh();
      state = ListingActionState(isLoading: false);
      return true;
    } catch (e) {
      state = ListingActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> softDeleteListing(String listingId) async {
    state = ListingActionState(isLoading: true);
    try {
      await _repository.softDeleteListing(listingId);
      _refresh();
      state = ListingActionState(isLoading: false);
      return true;
    } catch (e) {
      state = ListingActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> updateListing({
    required String listingId,
    required double expectedPrice,
    DateTime? pickupDate,
    String? notes,
    required bool requiresReverification,
  }) async {
    state = ListingActionState(isLoading: true);
    try {
      await _repository.updateListing(
        listingId: listingId,
        expectedPrice: expectedPrice,
        pickupDate: pickupDate,
        notes: notes,
        requiresReverification: requiresReverification,
      );
      _refresh();
      state = ListingActionState(isLoading: false);
      return true;
    } catch (e) {
      state = ListingActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> relistListing(RelistModel data) async {
    state = ListingActionState(isLoading: true);
    try {
      await _repository.relistListing(data);
      _refresh();
      state = ListingActionState(isLoading: false);
      return true;
    } catch (e) {
      state = ListingActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  void _refresh() {
    _ref.invalidate(rawMyListingsProvider);
    _ref.invalidate(listingAnalyticsProvider);
  }
}

final listingActionProvider = StateNotifierProvider<ListingActionNotifier, ListingActionState>((ref) {
  final repo = ref.watch(listingManagementRepositoryProvider);
  return ListingActionNotifier(repo, ref);
});
