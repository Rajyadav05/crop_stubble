import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction_model.dart';
import '../models/earnings_summary_model.dart';
import '../repositories/payments_repository.dart';
import 'auth_provider.dart';

// ── Repository ───────────────────────────────────────────────────────────────

final paymentsRepositoryProvider = Provider<PaymentsRepository>((ref) {
  return PaymentsRepository(Supabase.instance.client);
});

// ── Fetchers ─────────────────────────────────────────────────────────────────

final farmerTransactionsProvider = FutureProvider<List<TransactionModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];

  final repo = ref.watch(paymentsRepositoryProvider);
  return repo.fetchFarmerTransactions(user['id'] as String);
});

final earningsSummaryProvider = FutureProvider<EarningsSummaryModel>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) {
    return EarningsSummaryModel(
      totalEarnings: 0,
      pendingSettlements: 0,
      completedPayments: 0,
      monthlyEarnings: 0,
      totalTransactions: 0,
      pendingCount: 0,
      completedCount: 0,
    );
  }

  final repo = ref.watch(paymentsRepositoryProvider);
  return repo.fetchEarningsSummary(user['id'] as String);
});

// Admin-only: all transactions
final allTransactionsProvider = FutureProvider<List<TransactionModel>>((ref) async {
  final repo = ref.watch(paymentsRepositoryProvider);
  return repo.fetchAllTransactions();
});

// ── Action Notifier ──────────────────────────────────────────────────────────

class PaymentActionState {
  final bool isLoading;
  final String? error;
  PaymentActionState({this.isLoading = false, this.error});
}

class PaymentActionNotifier extends StateNotifier<PaymentActionState> {
  final PaymentsRepository _repository;
  final Ref _ref;

  PaymentActionNotifier(this._repository, this._ref) : super(PaymentActionState());

  Future<bool> processSettlement(String transactionId, String settlementRef, PaymentMode mode) async {
    state = PaymentActionState(isLoading: true);
    try {
      await _repository.processSettlement(transactionId, settlementRef, mode);
      _ref.invalidate(farmerTransactionsProvider);
      _ref.invalidate(earningsSummaryProvider);
      _ref.invalidate(allTransactionsProvider);
      state = PaymentActionState(isLoading: false);
      return true;
    } catch (e) {
      state = PaymentActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> completeSettlement(String transactionId) async {
    state = PaymentActionState(isLoading: true);
    try {
      await _repository.completeSettlement(transactionId);
      _ref.invalidate(farmerTransactionsProvider);
      _ref.invalidate(earningsSummaryProvider);
      _ref.invalidate(allTransactionsProvider);
      state = PaymentActionState(isLoading: false);
      return true;
    } catch (e) {
      state = PaymentActionState(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> updateStatus(String transactionId, PaymentStatus status, {String? notes}) async {
    state = PaymentActionState(isLoading: true);
    try {
      await _repository.updatePaymentStatus(transactionId, status, notes: notes);
      _ref.invalidate(farmerTransactionsProvider);
      _ref.invalidate(earningsSummaryProvider);
      _ref.invalidate(allTransactionsProvider);
      state = PaymentActionState(isLoading: false);
      return true;
    } catch (e) {
      state = PaymentActionState(isLoading: false, error: e.toString());
      return false;
    }
  }
}

final paymentActionProvider = StateNotifierProvider<PaymentActionNotifier, PaymentActionState>((ref) {
  final repo = ref.watch(paymentsRepositoryProvider);
  return PaymentActionNotifier(repo, ref);
});
