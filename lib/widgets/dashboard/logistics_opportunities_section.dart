import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/logistics_model.dart';

class LogisticsOpportunitiesSection extends StatelessWidget {
  final List<LogisticsModel> opportunities;

  const LogisticsOpportunitiesSection({super.key, required this.opportunities});

  @override
  Widget build(BuildContext context) {
    if (opportunities.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.upcomingPickups,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  l10n.viewAll,
                  style: const TextStyle(color: Color(0xFF69F0AE)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: opportunities.length > 3 ? 3 : opportunities.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final opp = opportunities[index];
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1a1a1a),
                  borderRadius: BorderRadius.circular(16),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.05)),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.local_shipping_rounded,
                                color: Color(0xFFB388FF), size: 18),
                            const SizedBox(width: 8),
                            Text(
                              opp.vehicleType,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFB388FF).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            _statusLabel(l10n, opp.status),
                            style: const TextStyle(
                              color: Color(0xFFB388FF),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.person_outline_rounded,
                            color: Colors.white54, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${l10n.driver}: ${opp.driverName} (${opp.driverPhone})',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            color: Colors.white54, size: 16),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${l10n.scheduled}: ${DateFormat.yMMMd().format(opp.pickupDate)} ${opp.pickupTime}',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2E7D32),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(l10n.viewLogistics,
                            style: const TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _statusLabel(dynamic l10n, LogisticsStatus status) {
    switch (status) {
      case LogisticsStatus.assigned:
        return l10n.logisticsStatusAssigned;
      case LogisticsStatus.pickup_pending:
        return l10n.logisticsStatusPickupPending;
      case LogisticsStatus.in_transit:
        return l10n.logisticsStatusInTransit;
      case LogisticsStatus.delivered:
        return l10n.logisticsStatusDelivered;
      case LogisticsStatus.completed:
        return l10n.logisticsStatusCompleted;
      case LogisticsStatus.cancelled:
        return l10n.logisticsStatusCancelled;
    }
  }
}
