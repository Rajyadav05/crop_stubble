import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/tracking_notifier.dart';

/// A dismissible warning banner shown when GPS accuracy exceeds 20 m.
/// Positioned at the top of the map stack.
class AccuracyWarningBanner extends StatelessWidget {
  const AccuracyWarningBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<TrackingNotifier, bool>(
      selector: (_, n) => n.isTracking && n.isLowAccuracy,
      builder: (_, show, __) => AnimatedSlide(
        offset: show ? Offset.zero : const Offset(0, -1),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 300),
          child: Container(
            margin: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFB71C1C).withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.redAccent.withValues(alpha: 0.6)),
            ),
            child: const Row(
              children: [
                Icon(Icons.gps_not_fixed, color: Colors.white, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Low GPS accuracy. Move to an open area for better signal.',
                    style: TextStyle(color: Colors.white, fontSize: 12.5),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
