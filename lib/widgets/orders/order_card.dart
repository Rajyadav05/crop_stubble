import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/order_model.dart';
import 'order_status_chip.dart';
import '../../providers/listing_provider.dart';
import '../../core/localization/localization_helper.dart';
import '../../utils/currency_formatter.dart';

class OrderCard extends ConsumerWidget {
  final OrderModel order;

  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final listingAsync = ref.watch(singleListingProvider(order.listingId));

    final d = order.createdAt.toLocal();
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year}';

    return InkWell(
      onTap: () => context.push('/order-details', extra: order),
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
                      const Icon(Icons.handshake_rounded,
                          color: Color(0xFFE040FB), size: 20),
                      const SizedBox(width: 8),
                      listingAsync.when(
                        data: (listing) => Text(
                          listing?.cropType ?? l10n.unknownCrop,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                        loading: () => const SizedBox(
                            width: 50,
                            height: 16,
                            child: LinearProgressIndicator()),
                        error: (_, __) => Text(l10n.listingError,
                            style: TextStyle(color: Colors.redAccent)),
                      ),
                    ],
                  ),
                  OrderStatusChip(status: order.status),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStat(
                      l10n.quantity, '${order.quantity.toStringAsFixed(1)} t'),
                  _buildStat(
                      l10n.offer, CurrencyFormatter.format(order.offeredPrice),
                      isHighlight: true),
                  _buildStat(l10n.date, formattedDate),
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
        Text(label,
            style: const TextStyle(color: Colors.white54, fontSize: 11)),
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
