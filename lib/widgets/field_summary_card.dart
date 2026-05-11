import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/field_area.dart';
import '../models/field_model.dart';
import '../models/tracking_session.dart';
import '../providers/tracking_notifier.dart';

/// Animated summary card that appears after polygon completion.
/// Shows area in m², acres and hectares, plus session metadata.
class FieldSummaryCard extends StatelessWidget {
  final FieldModel? staticField;
  const FieldSummaryCard({super.key, this.staticField});

  @override
  Widget build(BuildContext context) {
    if (staticField != null) {
      return _CardContent(area: staticField!.toFieldArea());
    }

    return Selector<TrackingNotifier, (TrackingStatus, FieldArea?)>(
      selector: (_, n) => (n.status, n.fieldArea),
      builder: (_, data, __) {
        final (status, area) = data;
        final visible = status == TrackingStatus.completed && area != null;

        return AnimatedSlide(
          offset: visible ? Offset.zero : const Offset(0, 1.2),
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutBack,
          child: AnimatedOpacity(
            opacity: visible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 350),
            child: visible ? _CardContent(area: area) : const SizedBox(),
          ),
        );
      },
    );
  }
}

class _CardContent extends StatelessWidget {
  final FieldArea area;
  const _CardContent({required this.area});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 6),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1628),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF00E676).withValues(alpha: 0.55),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00E676).withValues(alpha: 0.12),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header ────────────────────────────────────────────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF00E676).withValues(alpha: 0.1),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(17)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF00E676).withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Color(0xFF00E676), size: 16),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Field Mapped Successfully',
                  style: TextStyle(
                    color: Color(0xFF00E676),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.3,
                  ),
                ),
                const Spacer(),
                Text(
                  '${area.pointCount} pts',
                  style: const TextStyle(
                      color: Color(0xFF757575), fontSize: 11),
                ),
              ],
            ),
          ),

          // ── Area metrics grid ─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Row(
              children: [
                _AreaTile(
                  label: 'Square Metres',
                  value: area.squareMetersDisplay,
                  icon: Icons.square_foot_rounded,
                  color: const Color(0xFF40C4FF),
                ),
                _Divider(),
                _AreaTile(
                  label: 'Acres',
                  value: area.acresDisplay,
                  icon: Icons.landscape_rounded,
                  color: const Color(0xFF69F0AE),
                ),
                _Divider(),
                _AreaTile(
                  label: 'Hectares',
                  value: area.hectaresDisplay,
                  icon: Icons.grid_on_rounded,
                  color: const Color(0xFFFFD740),
                ),
              ],
            ),
          ),

          // ── Footer: accuracy ──────────────────────────────────────────────
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.03),
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(17)),
            ),
            child: Row(
              children: [
                const Icon(Icons.gps_fixed,
                    size: 12, color: Color(0xFF757575)),
                const SizedBox(width: 6),
                Text(
                  'Avg GPS accuracy: ${area.accuracyDisplay}',
                  style: const TextStyle(
                      color: Color(0xFF757575), fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// One metric tile inside the grid.
class _AreaTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _AreaTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: const TextStyle(
                color: Color(0xFF757575), fontSize: 9.5, letterSpacing: 0.5),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Container(
        width: 1,
        height: 48,
        color: Colors.white.withValues(alpha: 0.08),
      );
}
