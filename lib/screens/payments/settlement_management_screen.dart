import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/transaction_model.dart';
import '../../providers/payments_provider.dart';
import '../../widgets/payments/payment_status_chip.dart';
import '../../utils/currency_formatter.dart';

class SettlementManagementScreen extends ConsumerStatefulWidget {
  const SettlementManagementScreen({super.key});

  @override
  ConsumerState<SettlementManagementScreen> createState() =>
      _SettlementManagementScreenState();
}

class _SettlementManagementScreenState
    extends ConsumerState<SettlementManagementScreen> {
  @override
  Widget build(BuildContext context) {
    final transactionsAsync = ref.watch(allTransactionsProvider);
    final actionState = ref.watch(paymentActionProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(context.l10n.settlementManagement),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          transactionsAsync.when(
            loading: () => const Center(
                child: CircularProgressIndicator(color: Color(0xFF69F0AE))),
            error: (e, _) => Center(
                child: Text('${context.l10n.error}: $e',
                    style: const TextStyle(color: Colors.redAccent))),
            data: (transactions) {
              // Show only pending and processing transactions for settlement
              final pending = transactions
                  .where((t) =>
                      t.paymentStatus == PaymentStatus.pending ||
                      t.paymentStatus == PaymentStatus.processing)
                  .toList();

              if (pending.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.check_circle_outline,
                          size: 64, color: Color(0xFF00E676)),
                      const SizedBox(height: 16),
                      Text(context.l10n.allSettlementsProcessed,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 16)),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                color: const Color(0xFF69F0AE),
                onRefresh: () async => ref.invalidate(allTransactionsProvider),
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: pending.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final t = pending[index];
                    return _buildSettlementCard(context, ref, t);
                  },
                ),
              );
            },
          ),
          if (actionState.isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFF69F0AE)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSettlementCard(
      BuildContext context, WidgetRef ref, TransactionModel t) {
    return Card(
      color: const Color(0xFF1a1a1a),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  CurrencyFormatter.format(t.netFarmerEarning),
                  style: const TextStyle(
                      color: Color(0xFF69F0AE),
                      fontSize: 20,
                      fontWeight: FontWeight.bold),
                ),
                PaymentStatusChip(status: t.paymentStatus),
              ],
            ),
            const SizedBox(height: 12),
            Text('${context.l10n.orders}: ${t.orderId.substring(0, 8)}...',
                style: const TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 16),
            if (t.paymentStatus == PaymentStatus.pending) ...[
              ElevatedButton(
                onPressed: () => _showProcessDialog(context, ref, t),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF40C4FF),
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(context.l10n.processSettlement,
                    style: const TextStyle(
                        color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
            ] else if (t.paymentStatus == PaymentStatus.processing) ...[
              ElevatedButton(
                onPressed: () => _handleComplete(context, ref, t.id),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E676),
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: Text(context.l10n.markPaymentComplete,
                    style: const TextStyle(
                        color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _showProcessDialog(
      BuildContext context, WidgetRef ref, TransactionModel t) async {
    String reference = '';
    PaymentMode selectedMode = PaymentMode.bank_transfer;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1a1a1a),
              title: Text(context.l10n.processSettlement,
                  style: const TextStyle(color: Colors.white)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<PaymentMode>(
                    initialValue: selectedMode,
                    decoration:
                        InputDecoration(labelText: context.l10n.paymentMode),
                    items: PaymentMode.values
                        .map((m) => DropdownMenuItem(
                            value: m,
                            child: Text(_paymentModeLabel(context, m))))
                        .toList(),
                    onChanged: (v) => setDialogState(() => selectedMode = v!),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                        labelText: context.l10n.settlementReference),
                    onChanged: (v) => reference = v,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.white54)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(context.l10n.process,
                      style: const TextStyle(color: Color(0xFF40C4FF))),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirm == true) {
      final success = await ref
          .read(paymentActionProvider.notifier)
          .processSettlement(t.id, reference, selectedMode);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(context.l10n.settlementProcessingInitiated)));
      }
    }
  }

  Future<void> _handleComplete(
      BuildContext context, WidgetRef ref, String transactionId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: Text(context.l10n.completePaymentTitle,
            style: const TextStyle(color: Colors.white)),
        content: Text(context.l10n.confirmCompletePaymentMessage,
            style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(context.l10n.complete,
                style: const TextStyle(color: Color(0xFF00E676))),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await ref
          .read(paymentActionProvider.notifier)
          .completeSettlement(transactionId);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l10n.paymentMarkedAsCompleted)));
      }
    }
  }

  String _paymentModeLabel(BuildContext context, PaymentMode mode) {
    switch (mode) {
      case PaymentMode.manual:
        return context.l10n.paymentModeManual;
      case PaymentMode.bank_transfer:
        return context.l10n.paymentModeBankTransfer;
      case PaymentMode.upi:
        return context.l10n.paymentModeUpi;
      case PaymentMode.cash:
        return context.l10n.paymentModeCash;
    }
  }
}
