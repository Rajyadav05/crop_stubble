import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/farmer_model.dart';
import '../services/farmer_service.dart';
import 'auth_provider.dart';

// ── Notifier ─────────────────────────────────────────────────────────────────

class FarmerProfileNotifier extends StateNotifier<AsyncValue<Farmer?>> {
  final FarmerService _service;

  FarmerProfileNotifier(this._service) : super(const AsyncValue.loading());

  /// Load farmer profile by Supabase Auth UID.
  Future<void> loadProfile(String authUid) async {
    state = const AsyncValue.loading();
    try {
      final farmer = await _service.fetchProfile(authUid);
      state = AsyncValue.data(farmer);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Create the initial profile row right after sign-up.
  Future<bool> createProfile(Farmer farmer) async {
    try {
      final created = await _service.createProfile(farmer);
      state = AsyncValue.data(created);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  /// Update existing profile (onboarding completion + edit profile).
  Future<bool> updateProfile(Farmer farmer) async {
    try {
      final updated = await _service.updateProfile(farmer);
      state = AsyncValue.data(updated);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  /// Upload profile image and update local state.
  Future<String?> uploadImage(String authUid, File imageFile) async {
    try {
      final url = await _service.uploadProfileImage(authUid, imageFile);
      final current = state.valueOrNull;
      if (current != null) {
        state = AsyncValue.data(current.copyWith(profileImageUrl: url));
      }
      return url;
    } catch (e) {
      return null;
    }
  }

  /// Clear profile on sign-out.
  void clear() {
    state = const AsyncValue.data(null);
  }
}

// ── Provider ─────────────────────────────────────────────────────────────────

final farmerProfileProvider =
    StateNotifierProvider<FarmerProfileNotifier, AsyncValue<Farmer?>>(
  (ref) => FarmerProfileNotifier(ref.watch(farmerServiceProvider)),
);
