import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/logistics_model.dart';
import '../../providers/logistics_provider.dart';
import '../../widgets/logistics/logistics_timeline_widget.dart';

class LogisticsDetailsScreen extends ConsumerWidget {
  final LogisticsModel initialLogistics;

  const LogisticsDetailsScreen({super.key, required this.initialLogistics});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch for updates via logisticsDetailsProvider
    final detailsAsync = ref.watch(logisticsDetailsProvider(initialLogistics.orderId));
    final currentLogistics = detailsAsync.value ?? initialLogistics;
    final actionState = ref.watch(logisticsActionProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Logistics Tracker'),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTrackerHeader(currentLogistics),
                const SizedBox(height: 32),
                LogisticsTimelineWidget(currentStatus: currentLogistics.status),
                const SizedBox(height: 32),
                _buildInfoSection('Driver Information', [
                  _buildDetailRow('Name', currentLogistics.driverName),
                  _buildDetailRow('Phone', currentLogistics.driverPhone),
                ]),
                const SizedBox(height: 16),
                _buildInfoSection('Vehicle Information', [
                  _buildDetailRow('Registration', currentLogistics.vehicleNumber),
                  _buildDetailRow('Type', currentLogistics.vehicleType),
                ]),
                const SizedBox(height: 16),
                if (currentLogistics.notes != null && currentLogistics.notes!.isNotEmpty)
                  _buildInfoSection('Instructions', [
                    Text(currentLogistics.notes!, style: const TextStyle(color: Colors.white70)),
                  ]),
                
                const SizedBox(height: 32),
                _buildActionButtons(context, ref, currentLogistics),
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

  Widget _buildTrackerHeader(LogisticsModel currentLogistics) {
    final d = currentLogistics.pickupDate.toLocal();
    final formattedDate = '${d.day}/${d.month}/${d.year}';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Scheduled Pickup', style: TextStyle(color: Colors.white54, fontSize: 14)),
              Text(
                currentLogistics.status == LogisticsStatus.cancelled ? 'Cancelled' : 'Active',
                style: TextStyle(
                  color: currentLogistics.status == LogisticsStatus.cancelled ? Colors.redAccent : const Color(0xFF00E676),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(formattedDate, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
              Text(currentLogistics.pickupTime, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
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
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.white54)),
          Text(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, WidgetRef ref, LogisticsModel currentLogistics) {
    if (currentLogistics.status == LogisticsStatus.assigned || currentLogistics.status == LogisticsStatus.pickup_pending) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => _updateStatus(context, ref, currentLogistics.id, currentLogistics.orderId, LogisticsStatus.in_transit),
            icon: const Icon(Icons.airport_shuttle_rounded, color: Colors.black87),
            label: const Text('Start Transit', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE040FB),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _cancelLogistics(context, ref, currentLogistics.id, currentLogistics.orderId),
            icon: const Icon(Icons.cancel_outlined, color: Colors.redAccent),
            label: const Text('Cancel Assignment', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Colors.redAccent),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      );
    } else if (currentLogistics.status == LogisticsStatus.in_transit) {
      return ElevatedButton.icon(
        onPressed: () => _updateStatus(context, ref, currentLogistics.id, currentLogistics.orderId, LogisticsStatus.delivered),
        icon: const Icon(Icons.where_to_vote_rounded, color: Colors.black87),
        label: const Text('Mark as Delivered', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF69F0AE),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    } else if (currentLogistics.status == LogisticsStatus.delivered) {
      return ElevatedButton.icon(
        onPressed: () => context.push('/delivery-completion', extra: currentLogistics),
        icon: const Icon(Icons.task_alt_rounded, color: Colors.black87),
        label: const Text('Complete Delivery Workflow', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF00E676),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }

    return const SizedBox.shrink(); // No actions for completed/cancelled
  }

  Future<void> _updateStatus(BuildContext context, WidgetRef ref, String id, String orderId, LogisticsStatus status) async {
    final success = await ref.read(logisticsActionProvider.notifier).updateStatus(id, orderId, status);
    if (success && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Updated to ${status.displayName}')));
    }
  }

  Future<void> _cancelLogistics(BuildContext context, WidgetRef ref, String id, String orderId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: const Text('Cancel Assignment', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to cancel this logistics assignment? This will revert the order so it can be reassigned.', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Back', style: TextStyle(color: Colors.white54)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Cancel Logistics', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final success = await ref.read(logisticsActionProvider.notifier).updateStatus(id, orderId, LogisticsStatus.cancelled);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Logistics cancelled')));
        context.pop();
      }
    }
  }
}
