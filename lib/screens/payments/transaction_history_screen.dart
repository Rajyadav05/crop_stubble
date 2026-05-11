import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/transaction_model.dart';
import '../../providers/payments_provider.dart';
import '../../widgets/payments/transaction_card_widget.dart';

class TransactionHistoryScreen extends ConsumerStatefulWidget {
  const TransactionHistoryScreen({super.key});

  @override
  ConsumerState<TransactionHistoryScreen> createState() => _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends ConsumerState<TransactionHistoryScreen> {
  PaymentStatus? _filterStatus;
  String _sortBy = 'newest';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final transactionsAsync = ref.watch(farmerTransactionsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Transaction History'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          // ── Search ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search by order or reference...',
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1a1a1a),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),

          // ── Filters ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('All', null),
                        _buildFilterChip('Pending', PaymentStatus.pending),
                        _buildFilterChip('Processing', PaymentStatus.processing),
                        _buildFilterChip('Completed', PaymentStatus.completed),
                        _buildFilterChip('Failed', PaymentStatus.failed),
                      ],
                    ),
                  ),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.sort_rounded, color: Colors.white54),
                  color: const Color(0xFF1a1a1a),
                  onSelected: (v) => setState(() => _sortBy = v),
                  itemBuilder: (context) => [
                    const PopupMenuItem(value: 'newest', child: Text('Newest First', style: TextStyle(color: Colors.white))),
                    const PopupMenuItem(value: 'oldest', child: Text('Oldest First', style: TextStyle(color: Colors.white))),
                    const PopupMenuItem(value: 'highest', child: Text('Highest Earnings', style: TextStyle(color: Colors.white))),
                    const PopupMenuItem(value: 'lowest', child: Text('Lowest Earnings', style: TextStyle(color: Colors.white))),
                  ],
                ),
              ],
            ),
          ),

          // ── List ────────────────────────────────────────────────
          Expanded(
            child: transactionsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF69F0AE))),
              error: (e, _) => Center(child: Text('Error: $e', style: const TextStyle(color: Colors.redAccent))),
              data: (transactions) {
                var filtered = transactions.toList();

                // Apply status filter
                if (_filterStatus != null) {
                  filtered = filtered.where((t) => t.paymentStatus == _filterStatus).toList();
                }

                // Apply search
                if (_searchQuery.isNotEmpty) {
                  filtered = filtered.where((t) =>
                    t.orderId.toLowerCase().contains(_searchQuery) ||
                    t.id.toLowerCase().contains(_searchQuery) ||
                    (t.settlementReference ?? '').toLowerCase().contains(_searchQuery)
                  ).toList();
                }

                // Apply sort
                switch (_sortBy) {
                  case 'oldest':
                    filtered.sort((a, b) => a.createdAt.compareTo(b.createdAt));
                    break;
                  case 'highest':
                    filtered.sort((a, b) => b.netFarmerEarning.compareTo(a.netFarmerEarning));
                    break;
                  case 'lowest':
                    filtered.sort((a, b) => a.netFarmerEarning.compareTo(b.netFarmerEarning));
                    break;
                  default:
                    filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
                }

                if (filtered.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.receipt_long_rounded, size: 64, color: Colors.white24),
                        SizedBox(height: 16),
                        Text('No transactions found.', style: TextStyle(color: Colors.white54, fontSize: 16)),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: const Color(0xFF69F0AE),
                  onRefresh: () async => ref.invalidate(farmerTransactionsProvider),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) => TransactionCardWidget(transaction: filtered[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, PaymentStatus? status) {
    final isSelected = _filterStatus == status;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => setState(() => _filterStatus = status),
        selectedColor: const Color(0xFF69F0AE).withValues(alpha: 0.2),
        checkmarkColor: const Color(0xFF69F0AE),
        labelStyle: TextStyle(color: isSelected ? const Color(0xFF69F0AE) : Colors.white54),
        backgroundColor: const Color(0xFF1a1a1a),
        side: BorderSide(color: isSelected ? const Color(0xFF69F0AE) : Colors.white24),
      ),
    );
  }
}
