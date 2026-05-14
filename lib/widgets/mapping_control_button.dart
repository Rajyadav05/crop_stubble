import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/tracking_session.dart';
import '../providers/tracking_notifier.dart';
import '../core/localization/localization_helper.dart';
import 'save_field_bottom_sheet.dart';

/// Adaptive bottom button bar for all mapping lifecycle states.
///
/// idle / stopped  → green "Start Mapping"
/// tracking        → green "Finish Mapping" (main)  +  red cancel icon
/// completed       → outlined "Start New Mapping"
/// error           → red "Retry"
class MappingControlButton extends StatefulWidget {
  const MappingControlButton({super.key});

  @override
  State<MappingControlButton> createState() => _MappingControlButtonState();
}

class _MappingControlButtonState extends State<MappingControlButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1600))
      ..repeat(reverse: true);
    _scale = Tween<double>(begin: 1.0, end: 1.035)
        .animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TrackingNotifier>(
      builder: (context, notifier, _) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          child: _buildRow(context, notifier),
        );
      },
    );
  }

  Widget _buildRow(BuildContext context, TrackingNotifier notifier) {
    switch (notifier.status) {
      // ── Tracking: Finish (main) + Cancel (secondary) ─────────────────────
      case TrackingStatus.tracking:
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (notifier.mappingMode == MappingMode.manual)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _SmallActionBtn(
                      icon: Icons.undo_rounded,
                      label: context.l10n.undo,
                      onTap: notifier.removeLastPoint,
                    ),
                    const SizedBox(width: 8),
                    _SmallActionBtn(
                      icon: Icons.delete_sweep_rounded,
                      label: context.l10n.clear,
                      isDestructive: true,
                      onTap: notifier.clearPoints,
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: ScaleTransition(
                    scale: _scale,
                    child: _MainButton(
                      label: context.l10n.finishMapping,
                      icon: Icons.flag_rounded,
                      gradient: const [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                      glowColor: const Color(0xFF2E7D32),
                      onTap: notifier.finishMapping,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                _IconBtn(
                  icon: Icons.close_rounded,
                  color: const Color(0xFFB71C1C),
                  tooltip: 'Cancel tracking',
                  onTap: () => _confirmCancel(context, notifier),
                ),
              ],
            ),
          ],
        );

      // ── Completed: Start New Mapping ──────────────────────────────────────
      case TrackingStatus.completed:
        return Row(
          children: [
            Expanded(
              child: ScaleTransition(
                scale: _scale,
                child: _MainButton(
                  label: context.l10n.saveField,
                  icon: Icons.save_rounded,
                  gradient: const [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                  glowColor: const Color(0xFF2E7D32),
                  onTap: () => SaveFieldBottomSheet.show(context),
                ),
              ),
            ),
            const SizedBox(width: 10),
            _IconBtn(
              icon: Icons.delete_outline_rounded,
              color: const Color(0xFFB71C1C),
              tooltip: 'Discard field',
              onTap: () => _confirmCancel(context, notifier),
            ),
          ],
        );

      // ── Error ─────────────────────────────────────────────────────────────
      case TrackingStatus.error:
        return _MainButton(
          label: context.l10n.retry,
          icon: Icons.refresh_rounded,
          gradient: const [Color(0xFFB71C1C), Color(0xFFD32F2F)],
          glowColor: Colors.red,
          onTap: notifier.startTracking,
        );

      // ── Idle / stopped / default ──────────────────────────────────────────
      default:
        return _MainButton(
          label: context.l10n.startMapping,
          icon: Icons.play_arrow_rounded,
          gradient: const [Color(0xFF1B5E20), Color(0xFF2E7D32)],
          glowColor: const Color(0xFF2E7D32),
          onTap: () => _showModeSelection(context, notifier),
        );
    }
  }

  void _showModeSelection(BuildContext context, TrackingNotifier notifier) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A2E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.selectMappingMode,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.directions_walk_rounded, color: Color(0xFF69F0AE), size: 32),
                title: Text(context.l10n.walkAroundField, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                subtitle: Text(context.l10n.walkAroundFieldSubtitle, style: const TextStyle(color: Colors.white70)),
                tileColor: Colors.white.withValues(alpha: 0.05),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  Navigator.pop(ctx);
                  notifier.startTracking(mode: MappingMode.gps);
                },
              ),
              const SizedBox(height: 12),
              ListTile(
                leading: const Icon(Icons.touch_app_rounded, color: Color(0xFF69F0AE), size: 32),
                title: Text(context.l10n.drawOnMap, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                subtitle: Text(context.l10n.drawOnMapSubtitle, style: const TextStyle(color: Colors.white70)),
                tileColor: Colors.white.withValues(alpha: 0.05),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  Navigator.pop(ctx);
                  notifier.startTracking(mode: MappingMode.manual);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmCancel(
      BuildContext context, TrackingNotifier notifier) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(context.l10n.cancelMapping,
            style: const TextStyle(color: Colors.white)),
        content: Text(
          context.l10n.cancelMappingSubtitle,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.keepGoing,
                style: const TextStyle(color: Color(0xFF69F0AE))),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.discard,
                style: const TextStyle(color: Color(0xFFFF5252))),
          ),
        ],
      ),
    );
    if (confirmed == true) notifier.reset();
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _MainButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final List<Color> gradient;
  final Color glowColor;
  final VoidCallback onTap;

  const _MainButton({
    required this.label,
    required this.icon,
    required this.gradient,
    required this.glowColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(colors: gradient),
        boxShadow: [
          BoxShadow(
            color: glowColor.withValues(alpha: 0.4),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 24),
              const SizedBox(width: 8),
              Text(label,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.4)),
            ],
          ),
        ),
      ),
    );
  }
}


class _IconBtn extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String tooltip;
  final VoidCallback onTap;

  const _IconBtn(
      {required this.icon,
      required this.color,
      required this.tooltip,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: IconButton(
          icon: Icon(icon, color: color),
          onPressed: onTap,
        ),
      ),
    );
  }
}

class _SmallActionBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isDestructive;
  final VoidCallback onTap;

  const _SmallActionBtn({
    required this.icon,
    required this.label,
    this.isDestructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isDestructive ? const Color(0xFFFF5252) : const Color(0xFF69F0AE);
    return Material(
      color: color.withValues(alpha: 0.15),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 6),
              Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}
