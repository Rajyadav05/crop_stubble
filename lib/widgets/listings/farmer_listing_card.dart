import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/listing_model.dart';
import 'listing_status_chip.dart';
import '../../providers/listing_provider.dart';
import '../../core/localization/localization_helper.dart';
import '../../utils/currency_formatter.dart';

class FarmerListingCard extends ConsumerWidget {
  final ListingModel listing;
  final VoidCallback? onTapOverride;

  const FarmerListingCard({
    super.key,
    required this.listing,
    this.onTapOverride,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = listing.createdAt.toLocal();
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final formattedDate = '${months[d.month - 1]} ${d.day}, ${d.year}';

    final imagesAsync = ref.watch(listingImagesProvider(listing.id));

    return InkWell(
      onTap: onTapOverride ?? () => context.push('/listing-details', extra: listing),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E676).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.eco_rounded, color: Color(0xFF00E676), size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              listing.cropType,
                              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            if (listing.biomassType != null && listing.biomassType!.isNotEmpty)
                              Text(
                                listing.biomassType!,
                                style: const TextStyle(color: Colors.white54, fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ListingStatusChip(status: listing.status),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: _buildStat(context.l10n.weightLabel, '${listing.residueQuantity.toStringAsFixed(1)} T')),
                Container(width: 1, height: 30, color: Colors.white12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: _buildStat(context.l10n.priceLabel, CurrencyFormatter.format(listing.expectedPrice), isHighlight: true),
                  ),
                ),
                Container(width: 1, height: 30, color: Colors.white12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: _buildStat(context.l10n.listedLabel, formattedDate),
                  ),
                ),
              ],
            ),
            imagesAsync.when(
              data: (images) {
                if (images.isNotEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Row(
                      children: [
                        const Icon(Icons.photo_library_rounded, color: Colors.white38, size: 14),
                        const SizedBox(width: 6),
                        Text(context.l10n.photosAttached('${images.length}'), style: const TextStyle(color: Colors.white38, fontSize: 12)),
                      ],
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStat(String label, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 11),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            color: isHighlight ? const Color(0xFF69F0AE) : Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
