import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/order_model.dart';
import '../repositories/order_repository.dart';
import 'auth_provider.dart';

// ── Repository Provider ──────────────────────────────────────────────────────

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return OrderRepository(Supabase.instance.client);
});

// ── Orders Fetcher ───────────────────────────────────────────────────────────

final farmerOrdersProvider = FutureProvider<List<OrderModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  
  final repo = ref.watch(orderRepositoryProvider);
  return repo.fetchFarmerOrders(user['id'] as String);
});

// ── Action Notifier ──────────────────────────────────────────────────────────

class OrderActionState {
  final bool isLoading;
  final String? error;
  OrderActionState({this.isLoading = false, this.error});
}

class OrderActionNotifier extends StateNotifier<OrderActionState> {
  final OrderRepository _repository;
  final Ref _ref;

  OrderActionNotifier(this._repository, this._ref) : super(OrderActionState());

  Future<bool> acceptOrder(String orderId) async {
    state = OrderActionState(isLoading: true);
    try {
      await _repository.acceptOrder(orderId);
      _ref.invalidate(farmerOrdersProvider);
      state = OrderActionState(isLoading: false);
      return true;
    } catch (e) {
      state = OrderActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> updateOrderStatus(String orderId, OrderStatus status) async {
    state = OrderActionState(isLoading: true);
    try {
      await _repository.updateOrderStatus(orderId, status);
      _ref.invalidate(farmerOrdersProvider);
      state = OrderActionState(isLoading: false);
      return true;
    } catch (e) {
      state = OrderActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> simulateRequest(String listingId, double price, double quantity) async {
    state = OrderActionState(isLoading: true);
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) throw Exception('Not authenticated');

      await _repository.simulateBuyerRequest(
        listingId: listingId,
        farmerId: user['id'] as String,
        offeredPrice: price,
        quantity: quantity,
      );
      _ref.invalidate(farmerOrdersProvider);
      state = OrderActionState(isLoading: false);
      return true;
    } catch (e) {
      state = OrderActionState(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final orderActionProvider = StateNotifierProvider<OrderActionNotifier, OrderActionState>((ref) {
  final repo = ref.watch(orderRepositoryProvider);
  return OrderActionNotifier(repo, ref);
});
