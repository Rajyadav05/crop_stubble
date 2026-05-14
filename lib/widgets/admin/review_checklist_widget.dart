import 'package:flutter/material.dart';
import '../../models/listing_model.dart';
import '../../utils/currency_formatter.dart';

/// Shows a checklist of auto-validation signals the admin should verify.
class ReviewChecklistWidget extends StatelessWidget {
  final ListingModel listing;

  const ReviewChecklistWidget({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final checks = _buildChecks();

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.fact_check_rounded,
                  color: Color(0xFF00E676), size: 20),
              SizedBox(width: 8),
              Text('Auto-Validation Signals',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
            ],
          ),
          const SizedBox(height: 14),
          ...checks.map((c) => _CheckRow(
                label: c.$1,
                passed: c.$2,
                detail: c.$3,
              )),
        ],
      ),
    );
  }

  List<(String, bool, String)> _buildChecks() {
    final now = DateTime.now();
    final pickupOk =
        listing.pickupDate != null && listing.pickupDate!.isAfter(now);
    final priceRatio = listing.estimatedMarketPrice > 0
        ? listing.expectedPrice / listing.estimatedMarketPrice
        : 0.0;
    final pricingOk = priceRatio >= 0.2 && priceRatio <= 2.0;
    final quantityOk = listing.residueQuantity > 0 &&
        listing.residueQuantity <= 500;

    return [
      ('Residue quantity is realistic (≤ 500t)', quantityOk,
          '${listing.residueQuantity.toStringAsFixed(1)} t'),
      ('Pricing within normal range (0.2x–2x market)',
          pricingOk,
          '${CurrencyFormatter.format(listing.expectedPrice)} vs ${CurrencyFormatter.format(listing.estimatedMarketPrice)}'),
      ('Valid future pickup date', pickupOk,
          listing.pickupDate != null
              ? listing.pickupDate!.toLocal().toString().split(' ')[0]
              : 'Not set'),
      ('Status not auto-flagged by system',
          listing.status != ListingStatus.flagged,
          listing.status.displayName),
    ];
  }
}

class _CheckRow extends StatelessWidget {
  final String label;
  final bool passed;
  final String detail;

  const _CheckRow({
    required this.label,
    required this.passed,
    required this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final color = passed ? const Color(0xFF00E676) : Colors.redAccent;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            passed ? Icons.check_circle_rounded : Icons.cancel_rounded,
            color: color,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: Colors.white, fontSize: 13)),
                const SizedBox(height: 2),
                Text(detail,
                    style: TextStyle(
                        color: color.withValues(alpha: 0.8),
                        fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
