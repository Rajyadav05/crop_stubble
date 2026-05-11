import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../models/listing_model.dart';
import '../../providers/listing_provider.dart';
import '../../services/farmer_service.dart';
import '../../models/farmer_model.dart';
import '../../widgets/admin/verification_status_badge.dart';
import '../../widgets/admin/review_checklist_widget.dart';
import '../../widgets/admin/pricing_breakdown_card.dart';
import '../../widgets/admin/listing_image_gallery.dart';
import '../../widgets/admin/farmer_info_card.dart';
import '../../widgets/admin/moderation_action_dialog.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final _farmerProvider =
    FutureProvider.family<Farmer, String>((ref, farmerId) async {
  final service = FarmerService(Supabase.instance.client);
  return await service.getFarmerById(farmerId);
});

class ListingReviewScreen extends ConsumerWidget {
  final ListingModel listing;

  const ListingReviewScreen({super.key, required this.listing});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final imagesAsync = ref.watch(listingImagesProvider(listing.id));
    final farmerAsync = ref.watch(_farmerProvider(listing.farmerId));

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: const Text('Review Listing'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: VerificationStatusBadge(status: listing.status),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            _SectionHeader(
                icon: Icons.eco_rounded,
                title: listing.cropType,
                subtitle: 'ID: ${listing.id.substring(0, 8)}…'),
            const SizedBox(height: 20),

            // Images
            _sectionLabel('Uploaded Images'),
            const SizedBox(height: 8),
            imagesAsync.when(
              data: (images) => ListingImageGallery(images: images),
              loading: () => const _ImageSkeleton(),
              error: (e, _) => Text('Failed to load images: $e',
                  style: const TextStyle(color: Colors.redAccent)),
            ),
            const SizedBox(height: 20),

            // Auto-validation checklist
            ReviewChecklistWidget(listing: listing),
            const SizedBox(height: 16),

            // Pricing breakdown
            PricingBreakdownCard(listing: listing),
            const SizedBox(height: 16),

            // Farmer info
            farmerAsync.when(
              data: (farmer) => FarmerInfoCard(farmer: farmer),
              loading: () => const _CardSkeleton(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            const SizedBox(height: 16),

            // Listing notes
            if (listing.notes != null && listing.notes!.isNotEmpty) ...[
              _sectionLabel('Farmer Notes'),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF141414),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: Text(listing.notes!,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 14)),
              ),
              const SizedBox(height: 16),
            ],

            // Action buttons
            const SizedBox(height: 8),
            _ActionButtons(listing: listing),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) => Text(
        label,
        style: const TextStyle(
            color: Colors.white54,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 1),
      );
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _SectionHeader(
      {required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF00E676).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: const Color(0xFF00E676), size: 28),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            Text(subtitle,
                style: const TextStyle(color: Colors.white38, fontSize: 12)),
          ],
        ),
      ],
    );
  }
}

class _ActionButtons extends ConsumerWidget {
  final ListingModel listing;

  const _ActionButtons({required this.listing});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future<void> showDialog(ModerationAction action) async {
      final result = await showGeneralDialog<bool>(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'Dismiss',
        barrierColor: Colors.black54,
        transitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (_, __, ___) => ModerationActionDialog(
          listingId: listing.id,
          action: action,
        ),
      );
      if (result == true && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(
            action == ModerationAction.approve
                ? '✅ Listing approved successfully.'
                : action == ModerationAction.reject
                    ? '❌ Listing rejected.'
                    : '⚠️ Listing flagged for further review.',
          ),
          backgroundColor: const Color(0xFF1a2a1a),
        ));
        context.pop();
      }
    }

    final alreadyActioned = listing.status == ListingStatus.approved ||
        listing.status == ListingStatus.rejected;

    if (alreadyActioned) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Row(
          children: [
            const Icon(Icons.info_outline_rounded,
                color: Colors.white38, size: 18),
            const SizedBox(width: 10),
            Text(
              'This listing has already been ${listing.status.displayName.toLowerCase()}.',
              style: const TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () => showDialog(ModerationAction.approve),
            icon: const Icon(Icons.check_circle_rounded, size: 18),
            label: const Text('Approve Listing'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00E676),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              textStyle: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => showDialog(ModerationAction.flag),
                icon: const Icon(Icons.flag_rounded, size: 16),
                label: const Text('Flag'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                      color: Color(0xFFFFD740), width: 1.5),
                  foregroundColor: const Color(0xFFFFD740),
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => showDialog(ModerationAction.reject),
                icon: const Icon(Icons.cancel_rounded, size: 16),
                label: const Text('Reject'),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                      color: Colors.redAccent, width: 1.5),
                  foregroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ImageSkeleton extends StatelessWidget {
  const _ImageSkeleton();

  @override
  Widget build(BuildContext context) => Container(
        height: 220,
        decoration: BoxDecoration(
          color: const Color(0xFF1a1a1a),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
            child: CircularProgressIndicator(color: Color(0xFF00E676))),
      );
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) => Container(
        height: 100,
        decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
            child: CircularProgressIndicator(color: Color(0xFF00E676))),
      );
}
