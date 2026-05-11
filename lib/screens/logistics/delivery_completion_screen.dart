import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/logistics_model.dart';
import '../../providers/logistics_provider.dart';

class DeliveryCompletionScreen extends ConsumerWidget {
  final LogisticsModel logistics;

  const DeliveryCompletionScreen({super.key, required this.logistics});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actionState = ref.watch(logisticsActionProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Complete Delivery'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.verified_rounded, size: 80, color: Color(0xFF00E676)),
                const SizedBox(height: 24),
                const Text(
                  'Finalize Delivery',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Confirming this will mark the delivery as completed and finalize the entire marketplace transaction for this order.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white54, fontSize: 14),
                ),
                const SizedBox(height: 32),

                _buildSummaryCard(),

                const SizedBox(height: 32),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.orangeAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.orangeAccent.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.orangeAccent),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'This action is irreversible. The order and logistics will be permanently marked as completed.',
                          style: TextStyle(color: Colors.orangeAccent, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () => _handleComplete(context, ref),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00E676),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    'Confirm Completion',
                    style: TextStyle(color: Colors.black87, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () => context.pop(),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Go Back', style: TextStyle(color: Colors.white54)),
                ),
              ],
            ),
          ),
          if (actionState.isLoading)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFF00E676)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    final d = logistics.pickupDate.toLocal();
    final formattedDate = '${d.day}/${d.month}/${d.year}';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00E676).withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          _buildRow('Driver', logistics.driverName),
          _buildRow('Vehicle', '${logistics.vehicleType} — ${logistics.vehicleNumber}'),
          _buildRow('Pickup Date', formattedDate),
          _buildRow('Pickup Time', logistics.pickupTime),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Flexible(child: Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.end)),
        ],
      ),
    );
  }

  Future<void> _handleComplete(BuildContext context, WidgetRef ref) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: const Text('Confirm Completion', style: TextStyle(color: Colors.white)),
        content: const Text('This will finalize both the logistics and the parent order. Continue?', style: TextStyle(color: Colors.white70)),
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
      final success = await ref.read(logisticsActionProvider.notifier).updateStatus(
        logistics.id,
        logistics.orderId,
        LogisticsStatus.completed,
      );
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delivery completed! Transaction finalized.')));
        context.go('/logistics-dashboard');
      }
    }
  }
}
