import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/transaction_model.dart';
import '../models/earnings_summary_model.dart';

class PaymentsRepository {
  final SupabaseClient _supabase;

  PaymentsRepository(this._supabase);

  Future<List<TransactionModel>> fetchFarmerTransactions(String farmerId) async {
    final response = await _supabase
        .from('transactions')
        .select()
        .eq('farmer_id', farmerId)
        .order('created_at', ascending: false);

    return (response as List).map((json) => TransactionModel.fromJson(json)).toList();
  }

  Future<List<TransactionModel>> fetchAllTransactions() async {
    // Admin-only: RLS enforces this
    final response = await _supabase
        .from('transactions')
        .select()
        .order('created_at', ascending: false);

    return (response as List).map((json) => TransactionModel.fromJson(json)).toList();
  }

  Future<EarningsSummaryModel> fetchEarningsSummary(String farmerId) async {
    final response = await _supabase
        .from('transactions')
        .select()
        .eq('farmer_id', farmerId);

    return EarningsSummaryModel.fromTransactions(response as List);
  }

  Future<void> updatePaymentStatus(String transactionId, PaymentStatus status, {String? settlementRef, String? notes}) async {
    final updates = <String, dynamic>{
      'payment_status': status.name,
    };
    if (settlementRef != null) updates['settlement_reference'] = settlementRef;
    if (notes != null) updates['notes'] = notes;

    await _supabase
        .from('transactions')
        .update(updates)
        .eq('id', transactionId);
  }

  Future<void> processSettlement(String transactionId, String settlementRef, PaymentMode mode) async {
    await _supabase
        .from('transactions')
        .update({
          'payment_status': PaymentStatus.processing.name,
          'payment_mode': mode.name,
          'settlement_reference': settlementRef,
        })
        .eq('id', transactionId);
  }

  Future<void> completeSettlement(String transactionId) async {
    await _supabase
        .from('transactions')
        .update({
          'payment_status': PaymentStatus.completed.name,
        })
        .eq('id', transactionId);
  }
}
