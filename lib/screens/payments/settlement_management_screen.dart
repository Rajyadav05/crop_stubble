import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/transaction_model.dart';
import '../../providers/payments_provider.dart';
import '../../widgets/payments/payment_status_chip.dart';

class SettlementManagementScreen extends ConsumerStatefulWidget {
  const SettlementManagementScreen({super.key});

  @override
  ConsumerState<SettlementManagementScreen> createState() => _SettlementManagementScreenState();
}

class _SettlementManagementScreenState extends ConsumerState<SettlementManagementScreen> {
  @override
  Widget build(BuildContext context) {
    final transactionsAsync = ref.watch(allTransactionsProvider);
    final actionState = ref.watch(paymentActionProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Settlement Management'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          transactionsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF69F0AE))),
            error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.redAccent))),
            data: (transactions) {
              // Show only pending and processing transactions for settlement
              final pending = transactions.where((t) => t.paymentStatus == PaymentStatus.pending || t.paymentStatus == PaymentStatus.processing).toList();

              if (pending.isEmpty) {
                return const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle_outline, size: 64, color: Color(0xFF00E676)),
                      SizedBox(height: 16),
                      Text('All settlements processed!', style: TextStyle(color: Colors.white54, fontSize: 16)),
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

  Widget _buildSettlementCard(BuildContext context, WidgetRef ref, TransactionModel t) {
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
                  '₹${t.netFarmerEarning.toStringAsFixed(0)}',
                  style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 20, fontWeight: FontWeight.bold),
                ),
                PaymentStatusChip(status: t.paymentStatus),
              ],
            ),
            const SizedBox(height: 12),
            Text('Order: ${t.orderId.substring(0, 8)}...', style: const TextStyle(color: Colors.white54, fontSize: 12)),
            const SizedBox(height: 16),

            if (t.paymentStatus == PaymentStatus.pending) ...[
              ElevatedButton(
                onPressed: () => _showProcessDialog(context, ref, t),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF40C4FF),
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Process Settlement', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
            ] else if (t.paymentStatus == PaymentStatus.processing) ...[
              ElevatedButton(
                onPressed: () => _handleComplete(context, ref, t.id),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00E676),
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Mark Payment Complete', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _showProcessDialog(BuildContext context, WidgetRef ref, TransactionModel t) async {
    String reference = '';
    PaymentMode selectedMode = PaymentMode.bank_transfer;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1a1a1a),
              title: const Text('Process Settlement', style: TextStyle(color: Colors.white)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButtonFormField<PaymentMode>(
                    value: selectedMode,
                    decoration: const InputDecoration(labelText: 'Payment Mode'),
                    items: PaymentMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.displayName))).toList(),
                    onChanged: (v) => setDialogState(() => selectedMode = v!),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: const InputDecoration(labelText: 'Settlement Reference'),
                    onChanged: (v) => reference = v,
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Process', style: TextStyle(color: Color(0xFF40C4FF))),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirm == true) {
      final success = await ref.read(paymentActionProvider.notifier).processSettlement(t.id, reference, selectedMode);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Settlement processing initiated.')));
      }
    }
  }

  Future<void> _handleComplete(BuildContext context, WidgetRef ref, String transactionId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: const Text('Complete Payment', style: TextStyle(color: Colors.white)),
        content: const Text('Mark this settlement as completed? This action is final.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Complete', style: TextStyle(color: Color(0xFF00E676))),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await ref.read(paymentActionProvider.notifier).completeSettlement(transactionId);
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment marked as completed!')));
      }
    }
  }
}
