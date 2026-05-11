import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../models/listing_model.dart';
import '../../models/order_model.dart';
import '../../models/relist_model.dart';
import '../../providers/listing_management_provider.dart';
import '../../providers/listing_provider.dart';
import '../../providers/order_provider.dart';
import '../../widgets/listings/listing_status_chip.dart';

class ListingDetailsScreen extends ConsumerWidget {
  final ListingModel listing;

  const ListingDetailsScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listingsAsync = ref.watch(filteredSortedListingsProvider);
    final currentListing = listingsAsync.value?.firstWhere(
      (l) => l.id == listing.id,
      orElse: () => listing,
    ) ?? listing;

    final actionState = ref.watch(listingActionProvider);
    final canEdit = currentListing.status != ListingStatus.sold && currentListing.status != ListingStatus.deleted;
    final isPaused = currentListing.status == ListingStatus.paused;
    final isSold = currentListing.status == ListingStatus.sold;
    final isRejected = currentListing.status == ListingStatus.rejected;

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Listing Details', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          if (canEdit && !isPaused)
            IconButton(
              icon: const Icon(Icons.edit_rounded, color: Colors.white),
              onPressed: () => context.push('/edit-listing', extra: currentListing),
              tooltip: 'Edit Listing',
            ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildImagesCarousel(ref, currentListing.id),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  currentListing.cropType,
                                  style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                                ),
                                if (currentListing.biomassType != null && currentListing.biomassType!.isNotEmpty) ...[
                                  const SizedBox(height: 4),
                                  Text(
                                    currentListing.biomassType!,
                                    style: const TextStyle(color: Colors.white54, fontSize: 14),
                                  ),
                                ]
                              ],
                            ),
                          ),
                          ListingStatusChip(status: currentListing.status),
                        ],
                      ),
                      const SizedBox(height: 24),
                      
                      _buildSummaryCard(currentListing),
                      const SizedBox(height: 24),

                      _buildAIInsightCard(currentListing),
                      const SizedBox(height: 24),

                      _buildDetailsGrid(currentListing),
                      const SizedBox(height: 24),

                      _buildBuyerInterestSection(ref, currentListing.id),
                      const SizedBox(height: 32),
                      
                      // Actions
                      if (canEdit && !isPaused)
                        _buildActionButton(
                          context: context,
                          ref: ref,
                          label: 'Pause Listing',
                          icon: Icons.pause_circle_outline,
                          color: Colors.orangeAccent,
                          onTap: () => _handlePause(context, ref, currentListing.id),
                        ),
                      if (isPaused)
                        _buildActionButton(
                          context: context,
                          ref: ref,
                          label: 'Resume Listing',
                          icon: Icons.play_circle_outline,
                          color: const Color(0xFF00E676),
                          onTap: () => _handleResume(context, ref, currentListing.id),
                        ),
                      if (isSold || isRejected)
                        _buildActionButton(
                          context: context,
                          ref: ref,
                          label: 'Relist',
                          icon: Icons.refresh_rounded,
                          color: const Color(0xFF40C4FF),
                          onTap: () => _handleRelist(context, ref, currentListing),
                        ),
                      if (currentListing.status != ListingStatus.deleted) ...[
                        const SizedBox(height: 12),
                        _buildActionButton(
                          context: context,
                          ref: ref,
                          label: 'Delete Listing',
                          icon: Icons.delete_outline,
                          color: Colors.redAccent,
                          isOutlined: true,
                          onTap: () => _handleDelete(context, ref, currentListing.id),
                        ),
                      ],
                    ],
                  ),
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

  Widget _buildImagesCarousel(WidgetRef ref, String listingId) {
    final imagesAsync = ref.watch(listingImagesProvider(listingId));
    
    return imagesAsync.when(
      data: (images) {
        if (images.isEmpty) {
          return Container(
            height: 250,
            width: double.infinity,
            color: const Color(0xFF1a1a1a),
            child: const Center(
              child: Icon(Icons.image_not_supported_rounded, color: Colors.white24, size: 64),
            ),
          );
        }
        return SizedBox(
          height: 300,
          child: PageView.builder(
            itemCount: images.length,
            itemBuilder: (context, index) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(images[index].imageUrl, fit: BoxFit.cover),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          const Color(0xFF0d0d0d).withValues(alpha: 0.9),
                        ],
                        stops: const [0.7, 1.0],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    right: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        '${index + 1} / ${images.length}',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        );
      },
      loading: () => Container(
        height: 250,
        width: double.infinity,
        color: const Color(0xFF1a1a1a),
        child: const Center(child: CircularProgressIndicator(color: Color(0xFF00E676))),
      ),
      error: (_, __) => Container(
        height: 250,
        width: double.infinity,
        color: const Color(0xFF1a1a1a),
        child: const Center(child: Icon(Icons.error, color: Colors.redAccent)),
      ),
    );
  }

  Widget _buildSummaryCard(ListingModel listing) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF2E7D32), Color(0xFF1B5E20)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E7D32).withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCardStat('Expected Price', '₹${listing.expectedPrice.toStringAsFixed(0)}'),
              _buildCardStat('Quantity', '${listing.residueQuantity.toStringAsFixed(1)} T'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildAIInsightCard(ListingModel listing) {
    final diff = listing.expectedPrice - listing.estimatedMarketPrice;
    final isGoodDeal = diff <= 0;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF69F0AE).withValues(alpha: 0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF69F0AE).withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.auto_awesome, color: Color(0xFF69F0AE), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('AI Pricing Insight', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Text(
                  isGoodDeal 
                    ? 'Your price is highly competitive. Expect faster buyer interest and logistics assignment.'
                    : 'Your expected price is slightly above current market average. It may take longer to find a buyer.',
                  style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.4),
                ),
                const SizedBox(height: 8),
                Text('Market Avg: ₹${listing.estimatedMarketPrice.toStringAsFixed(0)}', style: const TextStyle(color: Color(0xFF69F0AE), fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailsGrid(ListingModel listing) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Listing Details', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1a1a1a),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            children: [
              _buildDetailRow(Icons.water_drop_outlined, 'Moisture Level', listing.moistureLevel != null ? '${listing.moistureLevel}%' : 'N/A'),
              const Divider(color: Colors.white12, height: 24),
              _buildDetailRow(Icons.agriculture_outlined, 'Harvest Date', listing.harvestDate != null ? DateFormat.yMMMd().format(listing.harvestDate!) : 'N/A'),
              const Divider(color: Colors.white12, height: 24),
              _buildDetailRow(Icons.calendar_today_outlined, 'Pickup Date', listing.pickupDate != null ? DateFormat.yMMMd().format(listing.pickupDate!) : 'Not set'),
              const Divider(color: Colors.white12, height: 24),
              _buildDetailRow(Icons.warehouse_outlined, 'Storage Available', listing.storageAvailability ? 'Yes' : 'No'),
              if (listing.notes != null && listing.notes!.isNotEmpty) ...[
                const Divider(color: Colors.white12, height: 24),
                _buildDetailRow(Icons.notes_rounded, 'Notes', listing.notes!),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.white54, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.white54, fontSize: 13)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBuyerInterestSection(WidgetRef ref, String listingId) {
    // In a real app, this would watch a specific provider for active negotiations or orders
    // For now we simulate that by reading the farmerOrdersProvider and filtering by listingId.
    final ordersAsync = ref.watch(farmerOrdersProvider);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Real-time Buyer Activity', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ordersAsync.when(
          data: (orders) {
            final listingOrders = orders.where((o) => o.listingId == listingId).toList();
            if (listingOrders.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1a1a1a),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.visibility_outlined, color: Colors.white38),
                    SizedBox(width: 16),
                    Expanded(
                      child: Text('Your listing is live. We will notify you the moment a factory makes a request.', style: TextStyle(color: Colors.white54, fontSize: 13)),
                    ),
                  ],
                ),
              );
            }
            
            return ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: listingOrders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final order = listingOrders[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF40C4FF).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF40C4FF).withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.request_page_rounded, color: Color(0xFF40C4FF)),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Buyer Request Received', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text('Status: ${order.status.displayName}', style: const TextStyle(color: Color(0xFF40C4FF), fontSize: 12)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {}, // Navigate to order details
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF40C4FF),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: const Text('View Deal'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF00E676))),
          error: (_, __) => const Text('Failed to load activity', style: TextStyle(color: Colors.redAccent)),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required BuildContext context,
    required WidgetRef ref,
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool isOutlined = false,
  }) {
    if (isOutlined) {
      return OutlinedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, color: color),
        label: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: color.withValues(alpha: 0.5)),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );
    }
    
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.black87),
      label: Text(label, style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // Action implementations
  Future<void> _handlePause(BuildContext context, WidgetRef ref, String id) async {
    final success = await ref.read(listingActionProvider.notifier).pauseListing(id);
    if (success && context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Listing paused')));
  }

  Future<void> _handleResume(BuildContext context, WidgetRef ref, String id) async {
    final success = await ref.read(listingActionProvider.notifier).resumeListing(id);
    if (success && context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Listing resumed')));
  }

  Future<void> _handleDelete(BuildContext context, WidgetRef ref, String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1a1a1a),
        title: const Text('Delete Listing', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to delete this listing?', style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete', style: TextStyle(color: Colors.redAccent))),
        ],
      ),
    );

    if (confirm == true) {
      final success = await ref.read(listingActionProvider.notifier).softDeleteListing(id);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Listing deleted')));
        context.pop(); 
      }
    }
  }

  Future<void> _handleRelist(BuildContext context, WidgetRef ref, ListingModel listing) async {
    double newPrice = listing.expectedPrice;
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1a1a1a),
          title: const Text('Relist Item', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('A new listing will be created.', style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 16),
              TextField(
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(labelText: 'Expected Price', labelStyle: TextStyle(color: Colors.white54)),
                controller: TextEditingController(text: newPrice.toString()),
                onChanged: (v) => newPrice = double.tryParse(v) ?? newPrice,
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel', style: TextStyle(color: Colors.white54))),
            TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Relist', style: TextStyle(color: Color(0xFF00E676)))),
          ],
        );
      },
    );

    if (confirm == true) {
      final data = RelistModel(
        originalListingId: listing.id,
        expectedPrice: newPrice,
        pickupDate: DateTime.now().add(const Duration(days: 7)),
        notes: listing.notes ?? '',
      );
      final success = await ref.read(listingActionProvider.notifier).relistListing(data);
      if (success && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Successfully relisted!')));
        context.pop();
      }
    }
  }
}
