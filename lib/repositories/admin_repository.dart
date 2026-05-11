import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';
import '../models/admin_action_model.dart';

class AdminRepository {
  final SupabaseClient _supabase;

  AdminRepository(this._supabase);

  Future<List<ListingModel>> fetchPendingListings() async {
    final response = await _supabase
        .from('listings')
        .select()
        .eq('status', 'pending')
        .order('created_at', ascending: true);
    
    return (response as List).map((e) => ListingModel.fromJson(e)).toList();
  }

  Future<List<ListingModel>> fetchFlaggedListings() async {
    final response = await _supabase
        .from('listings')
        .select()
        .eq('status', 'flagged')
        .order('created_at', ascending: true);
    
    return (response as List).map((e) => ListingModel.fromJson(e)).toList();
  }

  Future<void> approveListing(String listingId, String adminId, String? notes) async {
    await _updateListingStatus(listingId, 'approved');
    await _createAdminAction(
      adminId: adminId,
      listingId: listingId,
      actionType: 'approved',
      notes: notes,
    );
  }

  Future<void> rejectListing(String listingId, String adminId, String reason, String? notes) async {
    await _updateListingStatus(listingId, 'rejected');
    await _createAdminAction(
      adminId: adminId,
      listingId: listingId,
      actionType: 'rejected',
      reason: reason,
      notes: notes,
    );
  }

  Future<void> flagListing(String listingId, String adminId, String reason, String? notes) async {
    await _updateListingStatus(listingId, 'flagged');
    await _createAdminAction(
      adminId: adminId,
      listingId: listingId,
      actionType: 'flagged',
      reason: reason,
      notes: notes,
    );
  }

  Future<void> _updateListingStatus(String listingId, String newStatus) async {
    await _supabase
        .from('listings')
        .update({'status': newStatus})
        .eq('id', listingId);
  }

  Future<void> _createAdminAction({
    required String adminId,
    required String listingId,
    required String actionType,
    String? reason,
    String? notes,
  }) async {
    final action = AdminActionModel(
      id: '', // DB generates this
      adminId: adminId,
      listingId: listingId,
      actionType: actionType,
      reason: reason,
      notes: notes,
      createdAt: DateTime.now(),
    );
    await _supabase.from('admin_actions').insert(action.toJson());
  }
}
