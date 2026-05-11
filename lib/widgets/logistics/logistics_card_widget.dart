import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../models/logistics_model.dart';
import 'logistics_status_chip.dart';

class LogisticsCardWidget extends StatelessWidget {
  final LogisticsModel logistics;

  const LogisticsCardWidget({super.key, required this.logistics});

  @override
  Widget build(BuildContext context) {
    final d = logistics.pickupDate.toLocal();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year}';

    return InkWell(
      onTap: () => context.push('/logistics-details', extra: logistics),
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
                      const Icon(Icons.local_shipping_rounded, color: Color(0xFFE040FB), size: 20),
                      const SizedBox(width: 8),
                      Text(
                        logistics.vehicleNumber,
                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  LogisticsStatusChip(status: logistics.status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStat('Driver', logistics.driverName),
                  _buildStat('Date', formattedDate, isHighlight: true),
                  _buildStat('Time', logistics.pickupTime),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 11)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: isHighlight ? const Color(0xFF69F0AE) : Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
