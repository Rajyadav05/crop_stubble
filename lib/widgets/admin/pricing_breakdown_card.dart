import 'package:flutter/material.dart';
import '../../models/listing_model.dart';
import '../../utils/currency_formatter.dart';

class PricingBreakdownCard extends StatelessWidget {
  final ListingModel listing;

  const PricingBreakdownCard({super.key, required this.listing});

  @override
  Widget build(BuildContext context) {
    final priceRatio = listing.estimatedMarketPrice > 0
        ? (listing.expectedPrice / listing.estimatedMarketPrice * 100)
            .toStringAsFixed(1)
        : 'N/A';

    final isSuspicious = listing.estimatedMarketPrice > 0 &&
        (listing.expectedPrice > listing.estimatedMarketPrice * 2 ||
            listing.expectedPrice < listing.estimatedMarketPrice * 0.2);

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF141414),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSuspicious
              ? Colors.redAccent.withValues(alpha: 0.5)
              : Colors.white10,
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.currency_rupee_rounded,
                  color: Color(0xFF00E676), size: 20),
              const SizedBox(width: 8),
              const Text('Pricing Breakdown',
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15)),
              if (isSuspicious) ...[
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('SUSPICIOUS',
                      style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          _row('Residue Quantity',
              '${listing.residueQuantity.toStringAsFixed(2)} tonnes'),
          _row('Estimated Market Price',
              CurrencyFormatter.format(listing.estimatedMarketPrice)),
          _divider(),
          _row('Farmer Expected Price',
              CurrencyFormatter.format(listing.expectedPrice),
              highlight: true),
          _row('Price vs Market', '$priceRatio%',
              highlight: isSuspicious, danger: isSuspicious),
        ],
      ),
    );
  }

  Widget _row(String label, String value,
      {bool highlight = false, bool danger = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style:
                  const TextStyle(color: Colors.white54, fontSize: 13)),
          Text(
            value,
            style: TextStyle(
              color: danger
                  ? Colors.redAccent
                  : highlight
                      ? const Color(0xFF69F0AE)
                      : Colors.white,
              fontSize: 13,
              fontWeight:
                  highlight ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => const Padding(
        padding: EdgeInsets.only(bottom: 10),
        child: Divider(color: Colors.white10),
      );
}
