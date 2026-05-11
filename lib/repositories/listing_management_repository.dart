import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';
import '../models/listing_analytics_model.dart';
import '../models/relist_model.dart';

class ListingManagementRepository {
  final SupabaseClient _supabase;

  ListingManagementRepository(this._supabase);

  // Fetch all non-soft-deleted listings for the farmer
  Future<List<ListingModel>> fetchMyListings(String farmerId) async {
    final response = await _supabase
        .from('listings')
        .select()
        .eq('farmer_id', farmerId)
        .isFilter('deleted_at', null)
        .order('created_at', ascending: false);

    return (response as List<dynamic>)
        .map((e) => ListingModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // Fetch analytics for farmer
  Future<ListingAnalyticsModel> fetchListingAnalytics(String farmerId) async {
    final response = await _supabase
        .from('listings')
        .select('status')
        .eq('farmer_id', farmerId)
        .isFilter('deleted_at', null);

    int total = 0;
    int active = 0;
    int pending = 0;
    int sold = 0;
    int paused = 0;

    for (var row in (response as List<dynamic>)) {
      total++;
      final status = row['status'] as String;
      if (status == 'approved') {
        active++;
      } else if (status == 'pending') {
        pending++;
      } else if (status == 'sold') {
        sold++;
      } else if (status == 'paused') {
        paused++;
      }
    }

    return ListingAnalyticsModel(
      totalListings: total,
      activeCount: active,
      pendingCount: pending,
      soldCount: sold,
      pausedCount: paused,
    );
  }

  // Update listing (expected_price, pickup_date, notes)
  // Reverts to pending if currently approved
  Future<ListingModel> updateListing({
    required String listingId,
    required double expectedPrice,
    DateTime? pickupDate,
    String? notes,
    required bool requiresReverification,
  }) async {
    final updates = {
      'expected_price': expectedPrice,
      'pickup_date': pickupDate?.toIso8601String().split('T')[0],
      'notes': notes,
    };

    if (requiresReverification) {
      updates['status'] = 'pending';
    }

    final response = await _supabase
        .from('listings')
        .update(updates)
        .eq('id', listingId)
        .select()
        .single();

    return ListingModel.fromJson(response);
  }

  // Pause listing
  Future<ListingModel> pauseListing(String listingId) async {
    final response = await _supabase
        .from('listings')
        .update({
          'status': 'paused',
          'paused_at': DateTime.now().toIso8601String(),
        })
        .eq('id', listingId)
        .select()
        .single();

    return ListingModel.fromJson(response);
  }

  // Resume listing (sets status back to pending, requiring re-verification might be needed, or maybe back to approved?
  // Let's assume if they pause an approved listing, resuming it might make it active or pending.
  // Actually, standard is to make it pending for safety or restore previous state. Let's make it pending.)
  Future<ListingModel> resumeListing(String listingId) async {
    final response = await _supabase
        .from('listings')
        .update({
          'status': 'pending', // require re-verification or restore state based on business logic
          'paused_at': null,
        })
        .eq('id', listingId)
        .select()
        .single();

    return ListingModel.fromJson(response);
  }

  // Soft delete listing
  Future<void> softDeleteListing(String listingId) async {
    await _supabase
        .from('listings')
        .update({
          'status': 'deleted',
          'deleted_at': DateTime.now().toIso8601String(),
        })
        .eq('id', listingId);
  }

  // Relist sold or rejected listing
  Future<ListingModel> relistListing(RelistModel data) async {
    // 1. Fetch original listing
    final original = await _supabase
        .from('listings')
        .select()
        .eq('id', data.originalListingId)
        .single();

    // 2. Create new listing based on original, but with new price, pickup date, notes
    final newListingData = {
      'farmer_id': original['farmer_id'],
      'field_id': original['field_id'],
      'crop_type': original['crop_type'],
      'residue_quantity': original['residue_quantity'],
      'expected_price': data.expectedPrice,
      'estimated_market_price': original['estimated_market_price'],
      'pickup_date': data.pickupDate?.toIso8601String().split('T')[0],
      'notes': data.notes,
      'status': 'pending', // New listing is always pending
      'relisted_from_id': data.originalListingId,
    };

    // UUID Defense: Clean up empty strings
    newListingData.removeWhere((key, value) => (key.endsWith('_id') || key == 'id') && value == '');

    try {
      final response = await _supabase
          .from('listings')
          .insert(newListingData)
          .select()
          .single();
      return ListingModel.fromJson(response);
    } catch (e) {
      print('SUPABASE_INSERT_ERROR: Failed to relist listing.');
      print('Payload: $newListingData');
      rethrow;
    }
  }
}
