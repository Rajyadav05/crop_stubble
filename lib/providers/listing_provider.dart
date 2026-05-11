import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';
import '../models/listing_image_model.dart';
import '../repositories/listing_repository.dart';
import 'auth_provider.dart';

// ── Repository Provider ──────────────────────────────────────────────────────

final listingRepositoryProvider = Provider<ListingRepository>((ref) {
  return ListingRepository(Supabase.instance.client);
});

// ── StateNotifier Provider ───────────────────────────────────────────────────

class ListingNotifier extends StateNotifier<AsyncValue<ListingModel?>> {
  final ListingRepository _repository;
  final String _farmerId;

  ListingNotifier(this._repository, this._farmerId) : super(const AsyncValue.data(null));

  Future<bool> createListingWithImages({
    required ListingModel listing,
    required List<File> images,
  }) async {
    state = const AsyncValue.loading();
    try {
      // 1. Check for duplicates
      final isDuplicate = await _repository.checkDuplicateListing(listing.fieldId);
      if (isDuplicate) {
        throw Exception('An active listing for this field already exists.');
      }

      // 2. Create listing record first
      final createdListing = await _repository.createListing(listing);

      // 3. Upload images
      if (images.isNotEmpty) {
        final imageUrls = await _repository.uploadListingImages(_farmerId, images);
        
        // 4. Save image URLs to listing_images table
        for (var url in imageUrls) {
          await _repository.addListingImage(
            ListingImageModel(
              id: '', // db generated
              listingId: createdListing.id,
              imageUrl: url,
              createdAt: DateTime.now(),
            ),
          );
        }
      }
      
      state = AsyncValue.data(createdListing);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> updateListingStatus(ListingModel listing, ListingStatus newStatus) async {
    state = const AsyncValue.loading();
    try {
      final updatedListing = await _repository.updateListing(listing.copyWith(status: newStatus));
      state = AsyncValue.data(updatedListing);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> deleteListing(String listingId) async {
    state = const AsyncValue.loading();
    try {
      await _repository.softDeleteListing(listingId);
      state = const AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }
}

final listingNotifierProvider =
    StateNotifierProvider<ListingNotifier, AsyncValue<ListingModel?>>((ref) {
  final repository = ref.watch(listingRepositoryProvider);
  final user = ref.watch(currentUserProvider);
  final farmerId = user?['id'] as String? ?? '';
  return ListingNotifier(repository, farmerId);
});

// ── Future Provider for My Listings ──────────────────────────────────────────

final farmerListingsProvider = FutureProvider.autoDispose<List<ListingModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  
  final repository = ref.watch(listingRepositoryProvider);
  return await repository.fetchFarmerListings(user['id'] as String);
});

final listingImagesProvider = FutureProvider.family.autoDispose<List<ListingImageModel>, String>((ref, listingId) async {
  final repository = ref.watch(listingRepositoryProvider);
  return await repository.fetchListingImages(listingId);
});

final singleListingProvider = FutureProvider.family.autoDispose<ListingModel?, String>((ref, listingId) async {
  final repository = ref.watch(listingRepositoryProvider);
  // Re-using fetchFarmerListings implies it fetches current user's lists,
  // but if we need a single listing, we should fetch from DB.
  // We'll do a direct fetch here for convenience.
  final res = await Supabase.instance.client.from('listings').select().eq('id', listingId).maybeSingle();
  if (res == null) return null;
  return ListingModel.fromJson(res);
});
