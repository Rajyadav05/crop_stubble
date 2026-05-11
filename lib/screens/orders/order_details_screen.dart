import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/order_model.dart';
import '../../providers/order_provider.dart';
import '../../providers/listing_provider.dart';
import '../../providers/logistics_provider.dart';
import '../../widgets/orders/order_status_chip.dart';

class OrderDetailsScreen extends ConsumerWidget {
  final OrderModel order;

  const OrderDetailsScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Attempt to watch the latest order state if available from farmerOrdersProvider
    final ordersAsync = ref.watch(farmerOrdersProvider);
    final currentOrder = ordersAsync.value?.firstWhere(
      (o) => o.id == order.id,
      orElse: () => order,
    ) ?? order;

    final actionState = ref.watch(orderActionProvider);
    final listingAsync = ref.watch(singleListingProvider(currentOrder.listingId));

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Deal Details'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildHeader(currentOrder),
                const SizedBox(height: 24),
                
                listingAsync.when(
                  data: (listing) {
                    if (listing == null) return const Text('Listing not found', style: TextStyle(color: Colors.red));
                    return _buildListingDetails(listing.cropType, currentOrder.quantity, currentOrder.offeredPrice);
                  },
                  loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF00E676))),
                  error: (e, _) => Text('Error loading listing: $e', style: const TextStyle(color: Colors.redAccent)),
                ),
                
                const SizedBox(height: 32),
                _buildActionButtons(context, ref, currentOrder),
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

  Widget _buildHeader(OrderModel currentOrder) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Status', style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 8),
            OrderStatusChip(status: currentOrder.status),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text('Order Date', style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 4),
            Text(
              '${currentOrder.createdAt.toLocal().day}/${currentOrder.createdAt.toLocal().month}/${currentOrder.createdAt.toLocal().year}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildListingDetails(String cropType, double quantity, double price) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00E676).withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStat('Biomass Type', cropType),
              _buildStat('Quantity', '${quantity.toStringAsFixed(1)} t'),
            ],
          ),
          const Divider(color: Colors.white12, height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Offered Price', style: TextStyle(color: Colors.white54, fontSize: 16)),
              Text('₹${price.toStringAsFixed(0)}', 
                style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 13)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context, WidgetRef ref, OrderModel currentOrder) {
    if (currentOrder.status == OrderStatus.requested) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => _handleAccept(context, ref, currentOrder.id),
            icon: const Icon(Icons.check_circle_outline, color: Colors.black87),
            label: const Text('Accept Deal', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00E676),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () => _handleReject(context, ref, currentOrder.id),
            icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
            label: const Text('Reject Deal', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.redAccent),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      );
    } else if (currentOrder.status == OrderStatus.accepted || currentOrder.status == OrderStatus.pickup_pending) {
      // Check if logistics already exists for this order
      final logisticsAsync = ref.watch(logisticsDetailsProvider(currentOrder.id));
      return logisticsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFFE040FB))),
        error: (_, __) => const Text('Error loading logistics', style: TextStyle(color: Colors.redAccent)),
        data: (logistics) {
          if (logistics == null) {
            // No logistics assigned yet — show Assign Pickup button
            return ElevatedButton.icon(
              onPressed: () => context.push('/assign-pickup', extra: currentOrder),
              icon: const Icon(Icons.local_shipping_outlined, color: Colors.black87),
              label: const Text('Assign Pickup', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF40C4FF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          } else {
            // Logistics exists — show View Logistics button
            return ElevatedButton.icon(
              onPressed: () => context.push('/logistics-details', extra: logistics),
              icon: const Icon(Icons.map_rounded, color: Colors.black87),
              label: const Text('View Logistics', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE040FB),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            );
          }
        },
      );
    }

    return const SizedBox.shrink(); // No actions for completed/rejected
  }

  Future<void> _handleAccept(BuildContext context, WidgetRef ref, String id) async {
    final confirm = await _showConfirmDialog(context, 'Accept Deal', 'Are you sure you want to accept this deal? This will mark the listing as sold and reject all other pending requests automatically.');
    if (confirm == true) {
      final success = await ref.read(orderActionProvider.notifier).acceptOrder(id);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Deal accepted!')));
      }
    }
  }

  Future<void> _handleReject(BuildContext context, WidgetRef ref, String id) async {
    final confirm = await _showConfirmDialog(context, 'Reject Deal', 'Are you sure you want to reject this deal?');
    if (confirm == true) {
      final success = await ref.read(orderActionProvider.notifier).updateOrderStatus(id, OrderStatus.rejected);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Deal rejected')));
      }
    }
  }

  Future<void> _handleUpdateStatus(BuildContext context, WidgetRef ref, String id, OrderStatus status) async {
    final success = await ref.read(orderActionProvider.notifier).updateOrderStatus(id, status);
    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Status updated to ${status.displayName}')));
    }
  }

  Future<bool?> _showConfirmDialog(BuildContext context, String title, String content) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        content: Text(content, style: const TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Confirm', style: TextStyle(color: Color(0xFF00E676))),
          ),
        ],
      ),
    );
  }
}
