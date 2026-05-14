import 'package:flutter/material.dart';
import '../core/localization/localization_helper.dart';

/// The primary call-to-action button shown at the bottom of the map screen.
/// Currently a stub — functionality will be wired up in Phase 2.
class StartMappingButton extends StatefulWidget {
  /// Optional callback. Null means the button shows a "coming soon" snackbar.
  final VoidCallback? onPressed;

  const StartMappingButton({super.key, this.onPressed});

  @override
  State<StartMappingButton> createState() => _StartMappingButtonState();
}

class _StartMappingButtonState extends State<StartMappingButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    // Subtle breathing / pulse animation to draw the user's eye.
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.onPressed != null) {
      widget.onPressed!();
    } else {
      // Phase 1 stub — inform the user this is coming.
      final l10n = context.l10n;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.info_outline, color: Colors.white, size: 18),
              const SizedBox(width: 10),
              Text(
                l10n.fieldMappingComingSoon,
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF2E7D32),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
      child: ScaleTransition(
        scale: _pulseAnimation,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: _handleTap,
            icon: const Icon(Icons.play_arrow_rounded, size: 26),
            label: Text(
              context.l10n.startMapping,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2E7D32),
              foregroundColor: Colors.white,
              elevation: 6,
              shadowColor: const Color(0xFF1B5E20).withValues(alpha: 0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
