import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/logistics_model.dart';
import '../repositories/logistics_repository.dart';
import 'auth_provider.dart';
import 'order_provider.dart';

// ── Repository Provider ──────────────────────────────────────────────────────

final logisticsRepositoryProvider = Provider<LogisticsRepository>((ref) {
  return LogisticsRepository(Supabase.instance.client);
});

// ── Fetchers ─────────────────────────────────────────────────────────────────

final logisticsTasksProvider = FutureProvider<List<LogisticsModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];
  
  final repo = ref.watch(logisticsRepositoryProvider);
  return repo.fetchLogisticsTasks();
});

final logisticsDetailsProvider = FutureProvider.family<LogisticsModel?, String>((ref, orderId) async {
  final repo = ref.watch(logisticsRepositoryProvider);
  return repo.fetchLogisticsDetails(orderId);
});

// ── Action Notifier ──────────────────────────────────────────────────────────

class LogisticsActionState {
  final bool isLoading;
  final String? error;
  LogisticsActionState({this.isLoading = false, this.error});
}

class LogisticsActionNotifier extends StateNotifier<LogisticsActionState> {
  final LogisticsRepository _repository;
  final Ref _ref;

  LogisticsActionNotifier(this._repository, this._ref) : super(LogisticsActionState());

  Future<bool> createAssignment(LogisticsModel logistics) async {
    state = LogisticsActionState(isLoading: true);
    try {
      await _repository.createLogisticsAssignment(logistics);
      _ref.invalidate(logisticsTasksProvider);
      _ref.invalidate(logisticsDetailsProvider(logistics.orderId));
      state = LogisticsActionState(isLoading: false);
      return true;
    } catch (e) {
      state = LogisticsActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> updateStatus(String logisticsId, String orderId, LogisticsStatus status) async {
    state = LogisticsActionState(isLoading: true);
    try {
      await _repository.updateLogisticsStatus(logisticsId, status);
      _ref.invalidate(logisticsTasksProvider);
      _ref.invalidate(logisticsDetailsProvider(orderId));
      
      // If status completed or cancelled, invalidate orders to reflect synced state
      if (status == LogisticsStatus.completed || status == LogisticsStatus.cancelled) {
        _ref.invalidate(farmerOrdersProvider);
      }
      
      state = LogisticsActionState(isLoading: false);
      return true;
    } catch (e) {
      state = LogisticsActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> reschedule(String logisticsId, String orderId, DateTime newDate, String newTime) async {
    state = LogisticsActionState(isLoading: true);
    try {
      await _repository.reschedulePickup(logisticsId, newDate, newTime);
      _ref.invalidate(logisticsTasksProvider);
      _ref.invalidate(logisticsDetailsProvider(orderId));
      state = LogisticsActionState(isLoading: false);
      return true;
    } catch (e) {
      state = LogisticsActionState(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final logisticsActionProvider = StateNotifierProvider<LogisticsActionNotifier, LogisticsActionState>((ref) {
  final repo = ref.watch(logisticsRepositoryProvider);
  return LogisticsActionNotifier(repo, ref);
});
