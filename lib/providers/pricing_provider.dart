import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/pricing_estimation_model.dart';
import '../services/pricing_service.dart';
import 'auth_provider.dart';

final pricingServiceProvider = Provider<PricingService>((ref) {
  return PricingService(Supabase.instance.client);
});

final pricingHistoryProvider = FutureProvider<List<PricingEstimation>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  return ref.watch(pricingServiceProvider).fetchHistory(user['id'] as String);
});

class PricingNotifier extends StateNotifier<AsyncValue<PricingEstimation?>> {
  final PricingService _service;
  final Ref _ref;

  PricingNotifier(this._service, this._ref) : super(const AsyncValue.data(null));

  void calculate({
    required String fieldId,
    required String cropType,
    required double tonnes,
    required double distance,
  }) {
    state = const AsyncValue.loading();
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null || user['id'] == null) throw Exception('Session invalid. Please login again.');

      final result = _service.calculateEstimation(
        fieldId: fieldId,
        farmerId: user['id'] as String,
        cropType: cropType,
        estimatedTonnes: tonnes,
        distanceKm: distance,
      );
      state = AsyncValue.data(result);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<bool> save() async {
    final estimation = state.value;
    if (estimation == null) return false;

    state = const AsyncValue.loading();
    try {
      final saved = await _service.saveEstimation(estimation);
      state = AsyncValue.data(saved);
      // Refresh history
      _ref.invalidate(pricingHistoryProvider);
      return true;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
      return false;
    }
  }

  void reset() {
    state = const AsyncValue.data(null);
  }
}

final pricingNotifierProvider =
    StateNotifierProvider<PricingNotifier, AsyncValue<PricingEstimation?>>((ref) {
  return PricingNotifier(ref.watch(pricingServiceProvider), ref);
});
