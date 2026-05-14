import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/transaction_model.dart';
import '../../widgets/payments/payment_status_chip.dart';
import '../../widgets/payments/settlement_timeline_widget.dart';
import '../../utils/currency_formatter.dart';

class TransactionDetailsScreen extends ConsumerWidget {
  final TransactionModel transaction;

  const TransactionDetailsScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = transaction.createdAt.toLocal();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year}';

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Transaction Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header ──────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Payment Status', style: TextStyle(color: Colors.white54, fontSize: 14)),
                    const SizedBox(height: 8),
                    PaymentStatusChip(status: transaction.paymentStatus),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text('Date', style: TextStyle(color: Colors.white54, fontSize: 14)),
                    const SizedBox(height: 4),
                    Text(formattedDate, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 32),

            // ── Net Earnings Hero ─────────────────────────────────
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF69F0AE).withValues(alpha: 0.15),
                    const Color(0xFF00E676).withValues(alpha: 0.05),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFF69F0AE).withValues(alpha: 0.3)),
              ),
              child: Column(
                children: [
                  const Text('Net Earnings', style: TextStyle(color: Colors.white54, fontSize: 16)),
                  const SizedBox(height: 8),
                  Text(
                    CurrencyFormatter.format(transaction.netFarmerEarning),
                    style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Payment Breakdown ─────────────────────────────────
            _buildInfoSection('Payment Breakdown', [
              _buildRow('Transaction Amount', CurrencyFormatter.format(transaction.amount)),
              _buildRow('Platform Fee (5%)', '- ${CurrencyFormatter.format(transaction.platformFee)}', isDeduction: true),
              _buildRow('Logistics Fee (3%)', '- ${CurrencyFormatter.format(transaction.logisticsFee)}', isDeduction: true),
              const Divider(color: Colors.white24, height: 24),
              _buildRow('Net Farmer Earning', CurrencyFormatter.format(transaction.netFarmerEarning), isHighlight: true),
            ]),

            const SizedBox(height: 16),

            // ── Settlement Info ───────────────────────────────────
            _buildInfoSection('Settlement Details', [
              _buildRow('Payment Mode', transaction.paymentMode.displayName),
              if (transaction.settlementReference != null)
                _buildRow('Reference', transaction.settlementReference!),
              if (transaction.notes != null && transaction.notes!.isNotEmpty)
                _buildRow('Notes', transaction.notes!),
            ]),

            const SizedBox(height: 24),

            // ── Settlement Timeline ──────────────────────────────
            const Text('Settlement Timeline', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SettlementTimelineWidget(currentStatus: transaction.paymentStatus),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1a1a1a),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildRow(String label, String value, {bool isDeduction = false, bool isHighlight = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Text(
            value,
            style: TextStyle(
              color: isDeduction ? Colors.redAccent : (isHighlight ? const Color(0xFF69F0AE) : Colors.white),
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
              fontSize: isHighlight ? 16 : 14,
            ),
          ),
        ],
      ),
    );
  }
}
