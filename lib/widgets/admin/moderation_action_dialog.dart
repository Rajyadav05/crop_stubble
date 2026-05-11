import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/admin_provider.dart';
import 'moderation_reason_input.dart';

enum ModerationAction { approve, reject, flag }

class ModerationActionDialog extends ConsumerStatefulWidget {
  final String listingId;
  final ModerationAction action;

  const ModerationActionDialog({
    super.key,
    required this.listingId,
    required this.action,
  });

  @override
  ConsumerState<ModerationActionDialog> createState() =>
      _ModerationActionDialogState();
}

class _ModerationActionDialogState
    extends ConsumerState<ModerationActionDialog> {
  final _reasonCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _reasonCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  (Color, IconData, String) get _style {
    switch (widget.action) {
      case ModerationAction.approve:
        return (const Color(0xFF00E676), Icons.check_circle_rounded, 'Approve');
      case ModerationAction.reject:
        return (Colors.redAccent, Icons.cancel_rounded, 'Reject');
      case ModerationAction.flag:
        return (
          const Color(0xFFFFD740),
          Icons.flag_rounded,
          'Flag as Suspicious'
        );
    }
  }

  Future<void> _submit() async {
    final requiresReason = widget.action != ModerationAction.approve;
    if (requiresReason && _reasonCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('A reason is required.')),
      );
      return;
    }

    setState(() => _loading = true);
    final notifier = ref.read(moderationNotifierProvider.notifier);
    bool success = false;

    switch (widget.action) {
      case ModerationAction.approve:
        success = await notifier.approveListing(
            widget.listingId, _notesCtrl.text.trim());
        break;
      case ModerationAction.reject:
        success = await notifier.rejectListing(widget.listingId,
            _reasonCtrl.text.trim(), _notesCtrl.text.trim());
        break;
      case ModerationAction.flag:
        success = await notifier.flagListing(widget.listingId,
            _reasonCtrl.text.trim(), _notesCtrl.text.trim());
        break;
    }

    if (mounted) {
      setState(() => _loading = false);
      if (success) {
        Navigator.of(context).pop(true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Action failed. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final (color, icon, label) = _style;
    final requiresReason = widget.action != ModerationAction.approve;

    return Dialog(
      backgroundColor: const Color(0xFF1a1a1a),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(width: 12),
                Text(label,
                    style: TextStyle(
                        color: color,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 20),
            if (requiresReason) ...[
              ModerationReasonInput(
                controller: _reasonCtrl,
                label: 'Reason',
                required: true,
              ),
              const SizedBox(height: 14),
            ],
            ModerationReasonInput(
              controller: _notesCtrl,
              label: 'Additional Notes',
              required: false,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _loading ? null : () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white24),
                      foregroundColor: Colors.white54,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _loading ? null : _submit,
                    icon: _loading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.black))
                        : Icon(icon, size: 16),
                    label: Text(label),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
