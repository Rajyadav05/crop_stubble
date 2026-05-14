import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/listing_model.dart';
import '../../providers/listing_provider.dart';
import '../../widgets/listings/upload_progress_widget.dart';
import '../../utils/currency_formatter.dart';

class ListingPreviewScreen extends ConsumerStatefulWidget {
  final ListingModel listing;
  final List<File> images;

  const ListingPreviewScreen({
    super.key,
    required this.listing,
    required this.images,
  });

  @override
  ConsumerState<ListingPreviewScreen> createState() =>
      _ListingPreviewScreenState();
}

class _ListingPreviewScreenState extends ConsumerState<ListingPreviewScreen> {
  bool _isUploading = false;

  Future<void> _submit() async {
    setState(() => _isUploading = true);

    final success = await ref
        .read(listingNotifierProvider.notifier)
        .createListingWithImages(
          listing: widget.listing,
          images: widget.images,
        );

    if (success && mounted) {
      ref.invalidate(farmerListingsProvider);
      context.go('/listing-success');
    } else if (mounted) {
      setState(() => _isUploading = false);
      final error = ref.read(listingNotifierProvider).error;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('${context.l10n.failedToSubmit}: $error'),
            backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.reviewListing)),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildSummaryCard(context),
                const SizedBox(height: 20),
                _buildImagesPreview(context),
                const SizedBox(height: 32),
                if (_isUploading)
                  UploadProgressWidget(isUploading: _isUploading)
                else
                  ElevatedButton(
                    onPressed: _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: const Color(0xFF00E676),
                      foregroundColor: Colors.black,
                    ),
                    child: Text(l10n.confirmAndPublishListing,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
              ],
            ),
          ),
          if (_isUploading) Container(color: Colors.black54),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.listingSummary,
              style: const TextStyle(
                  color: Color(0xFF00E676),
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          const Divider(color: Colors.white24, height: 30),
          _buildRow(l10n.cropType, widget.listing.cropType),
          const SizedBox(height: 12),
          _buildRow(l10n.totalResidue,
              '${widget.listing.residueQuantity.toStringAsFixed(1)} tonnes'),
          const SizedBox(height: 12),
          _buildRow(l10n.expectedPayout,
              CurrencyFormatter.format(widget.listing.expectedPrice),
              isHighlight: true),
          if (widget.listing.pickupDate != null) ...[
            const SizedBox(height: 12),
            _buildRow(l10n.pickupDate,
                '${widget.listing.pickupDate!.day}/${widget.listing.pickupDate!.month}/${widget.listing.pickupDate!.year}'),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, {bool isHighlight = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white54, fontSize: 14)),
        Text(value,
            style: TextStyle(
              color: isHighlight ? const Color(0xFF69F0AE) : Colors.white,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
              fontSize: isHighlight ? 16 : 14,
            )),
      ],
    );
  }

  Widget _buildImagesPreview(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.imagesAttached(widget.images.length.toString()),
            style: const TextStyle(
                color: Colors.white70, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.images.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(right: 12),
                width: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: DecorationImage(
                    image: FileImage(widget.images[index]),
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
