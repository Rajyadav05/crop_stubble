import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/localization/localization_helper.dart';
import '../models/tracking_session.dart';
import '../providers/tracking_notifier.dart';

/// Sliding bottom panel that shows live tracking statistics.
/// Visible only while tracking or after stopping.
class TrackingInfoPanel extends StatelessWidget {
  const TrackingInfoPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackingNotifier>(
      builder: (context, notifier, _) {
        final visible = notifier.status == TrackingStatus.tracking ||
            notifier.status == TrackingStatus.stopped;

        return AnimatedSlide(
          offset: visible ? Offset.zero : const Offset(0, 1),
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: visible ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: _PanelContent(notifier: notifier),
          ),
        );
      },
    );
  }
}

class _PanelContent extends StatelessWidget {
  final TrackingNotifier notifier;
  const _PanelContent({required this.notifier});

  @override
  Widget build(BuildContext context) {
    final loc = notifier.currentLocation;
    final session = notifier.session;
    final isTracking = notifier.isTracking;
    final l10n = context.l10n;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isTracking
              ? const Color(0xFF00E676).withValues(alpha: 0.7)
              : const Color(0xFF757575).withValues(alpha: 0.5),
          width: 1.2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ── Header row ────────────────────────────────────────────────────
          Row(
            children: [
              // Status dot
              if (isTracking) _PulseDot() else const SizedBox(width: 10),
              const SizedBox(width: 8),
              Text(
                notifier.mappingMode == MappingMode.manual
                    ? (isTracking ? l10n.drawingField : l10n.fieldDrawn)
                    : (isTracking ? l10n.recordingPath : l10n.pathRecorded),
                style: TextStyle(
                  color: isTracking
                      ? const Color(0xFF00E676)
                      : const Color(0xFFBDBDBD),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const Spacer(),
              // Timer
              Text(
                session.durationDisplay,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontFeatures: [],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // ── Stats row ──────────────────────────────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _StatChip(
                icon: Icons.location_on,
                label: l10n.points,
                value: '${notifier.pointCount}',
                color: const Color(0xFF69F0AE),
              ),
              if (notifier.mappingMode == MappingMode.manual) ...[
                _StatChip(
                  icon: Icons.square_foot_rounded,
                  label: l10n.areaSqm,
                  value: notifier.currentAreaSqM.toStringAsFixed(0),
                  color: const Color(0xFF69F0AE),
                ),
                _StatChip(
                  icon: Icons.landscape_rounded,
                  label: l10n.areaHa,
                  value: (notifier.currentAreaSqM / 10000).toStringAsFixed(2),
                  color: const Color(0xFF69F0AE),
                ),
              ] else ...[
                _StatChip(
                  icon: Icons.my_location,
                  label: l10n.accuracy,
                  value: loc != null
                      ? '±${loc.accuracy?.toStringAsFixed(1) ?? '--'} m'
                      : '--',
                  color: notifier.isLowAccuracy
                      ? const Color(0xFFFF5252)
                      : const Color(0xFF69F0AE),
                ),
                _StatChip(
                  icon: Icons.explore,
                  label: l10n.latitude,
                  value: loc != null ? loc.latitude.toStringAsFixed(5) : '--',
                  color: Colors.white70,
                ),
                _StatChip(
                  icon: Icons.explore_outlined,
                  label: l10n.longitude,
                  value: loc != null ? loc.longitude.toStringAsFixed(5) : '--',
                  color: Colors.white70,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Individual stat chip inside the panel.
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(height: 3),
        Text(
          value,
          style: TextStyle(
              color: color, fontSize: 11, fontWeight: FontWeight.w700),
        ),
        Text(
          label,
          style: const TextStyle(
              color: Color(0xFF757575), fontSize: 9, letterSpacing: 0.8),
        ),
      ],
    );
  }
}

/// Pulsing green recording indicator dot.
class _PulseDot extends StatefulWidget {
  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.4, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _anim,
      child: Container(
        width: 10,
        height: 10,
        decoration: const BoxDecoration(
          color: Color(0xFF00E676),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
