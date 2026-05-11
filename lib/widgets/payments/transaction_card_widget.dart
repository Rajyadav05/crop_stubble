import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/transaction_model.dart';
import 'payment_status_chip.dart';

class TransactionCardWidget extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionCardWidget({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final d = transaction.createdAt.toLocal();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year}';

    return InkWell(
      onTap: () => context.push('/transaction-details', extra: transaction),
      borderRadius: BorderRadius.circular(16),
      child: Card(
        color: const Color(0xFF1a1a1a),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white12, width: 1),
        ),
        margin: EdgeInsets.zero,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFF69F0AE), size: 20),
                      const SizedBox(width: 8),
                      Text(
                        '₹${transaction.netFarmerEarning.toStringAsFixed(0)}',
                        style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  PaymentStatusChip(status: transaction.paymentStatus),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStat('Total', '₹${transaction.amount.toStringAsFixed(0)}'),
                  _buildStat('Platform Fee', '₹${transaction.platformFee.toStringAsFixed(0)}'),
                  _buildStat('Date', formattedDate),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
