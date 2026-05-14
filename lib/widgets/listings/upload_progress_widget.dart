import 'package:flutter/material.dart';
import '../../core/localization/localization_helper.dart';

class UploadProgressWidget extends StatelessWidget {
  final bool isUploading;

  const UploadProgressWidget({super.key, required this.isUploading});

  @override
  Widget build(BuildContext context) {
    if (!isUploading) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF00E676).withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(color: Color(0xFF00E676), strokeWidth: 2),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.uploadingAndProcessing, 
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                Text(context.l10n.compressingImagesAndSavingListing, 
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.6), fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
