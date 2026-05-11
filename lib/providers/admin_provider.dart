import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/listing_model.dart';
import '../repositories/admin_repository.dart';
import 'auth_provider.dart';

// ── Repository ──────────────────────────────────────────────────────────────

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(Supabase.instance.client);
});

// ── Future Providers for Listing Lists ──────────────────────────────────────

final pendingListingsProvider = FutureProvider.autoDispose<List<ListingModel>>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  return await repo.fetchPendingListings();
});

final flaggedListingsProvider = FutureProvider.autoDispose<List<ListingModel>>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  return await repo.fetchFlaggedListings();
});

// ── StateNotifier for Moderation Actions ───────────────────────────────────

class ModerationNotifier extends StateNotifier<AsyncValue<void>> {
  final AdminRepository _repository;
  final String _adminId;
  final Ref _ref;

  ModerationNotifier(this._repository, this._adminId, this._ref) : super(const AsyncValue.data(null));

  Future<bool> approveListing(String listingId, String? notes) async {
    state = const AsyncValue.loading();
    try {
      await _repository.approveListing(listingId, _adminId, notes);
      _invalidateLists();
      state = const AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> rejectListing(String listingId, String reason, String? notes) async {
    state = const AsyncValue.loading();
    try {
      await _repository.rejectListing(listingId, _adminId, reason, notes);
      _invalidateLists();
      state = const AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  Future<bool> flagListing(String listingId, String reason, String? notes) async {
    state = const AsyncValue.loading();
    try {
      await _repository.flagListing(listingId, _adminId, reason, notes);
      _invalidateLists();
      state = const AsyncValue.data(null);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  void _invalidateLists() {
    _ref.invalidate(pendingListingsProvider);
    _ref.invalidate(flaggedListingsProvider);
  }
}

final moderationNotifierProvider = StateNotifierProvider<ModerationNotifier, AsyncValue<void>>((ref) {
  final repo = ref.watch(adminRepositoryProvider);
  final user = ref.watch(currentUserProvider);
  final adminId = user?['id'] as String? ?? '';
  return ModerationNotifier(repo, adminId, ref);
});
