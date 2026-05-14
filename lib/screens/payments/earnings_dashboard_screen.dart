import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/payments_provider.dart';
import '../../widgets/payments/earnings_summary_card.dart';
import '../../widgets/payments/transaction_card_widget.dart';
import '../../utils/currency_formatter.dart';

class EarningsDashboardScreen extends ConsumerWidget {
  const EarningsDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summaryAsync = ref.watch(earningsSummaryProvider);
    final transactionsAsync = ref.watch(farmerTransactionsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('My Earnings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_rounded),
            tooltip: 'Transaction History',
            onPressed: () => context.push('/transaction-history'),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: const Color(0xFF69F0AE),
        onRefresh: () async {
          ref.invalidate(earningsSummaryProvider);
          ref.invalidate(farmerTransactionsProvider);
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Earnings Summary Cards ──────────────────────────────
              summaryAsync.when(
                loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF69F0AE))),
                error: (e, _) => Text('Error: $e', style: const TextStyle(color: Colors.redAccent)),
                data: (summary) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          EarningsSummaryCard(
                            label: 'Total Earnings',
                            value: CurrencyFormatter.format(summary.totalEarnings),
                            icon: Icons.account_balance_wallet_rounded,
                            color: const Color(0xFF69F0AE),
                          ),
                          const SizedBox(width: 12),
                          EarningsSummaryCard(
                            label: 'This Month',
                            value: CurrencyFormatter.format(summary.monthlyEarnings),
                            icon: Icons.calendar_month_rounded,
                            color: const Color(0xFF40C4FF),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          EarningsSummaryCard(
                            label: 'Pending',
                            value: CurrencyFormatter.format(summary.pendingSettlements),
                            icon: Icons.hourglass_empty_rounded,
                            color: Colors.orangeAccent,
                          ),
                          const SizedBox(width: 12),
                          EarningsSummaryCard(
                            label: 'Completed',
                            value: CurrencyFormatter.format(summary.completedPayments),
                            icon: Icons.check_circle_outline,
                            color: const Color(0xFF00E676),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 32),
              const Text('Recent Transactions', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),

              // ── Recent Transactions List ────────────────────────────
              transactionsAsync.when(
                loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF69F0AE))),
                error: (e, _) => Text('Error: $e', style: const TextStyle(color: Colors.redAccent)),
                data: (transactions) {
                  if (transactions.isEmpty) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.only(top: 40),
                        child: Column(
                          children: [
                            Icon(Icons.receipt_long_rounded, size: 64, color: Colors.white24),
                            SizedBox(height: 16),
                            Text('No transactions yet.', style: TextStyle(color: Colors.white54, fontSize: 16)),
                            SizedBox(height: 8),
                            Text('Complete a delivery to see earnings here.', style: TextStyle(color: Colors.white38, fontSize: 13)),
                          ],
                        ),
                      ),
                    );
                  }

                  // Show up to 5 recent transactions
                  final recent = transactions.take(5).toList();
                  return Column(
                    children: [
                      ...recent.map((t) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: TransactionCardWidget(transaction: t),
                      )),
                      if (transactions.length > 5)
                        TextButton(
                          onPressed: () => context.push('/transaction-history'),
                          child: const Text('View All Transactions →', style: TextStyle(color: Color(0xFF69F0AE))),
                        ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
