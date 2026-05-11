import 'package:flutter/material.dart';

/// A text input widget for admins to enter a moderation reason.
class ModerationReasonInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool required;

  const ModerationReasonInput({
    super.key,
    required this.controller,
    this.label = 'Reason',
    this.required = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
            ),
            if (required)
              const Text('  *', style: TextStyle(color: Colors.redAccent, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: 3,
          style: const TextStyle(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Enter reason...',
            hintStyle: const TextStyle(color: Colors.white24),
            filled: true,
            fillColor: const Color(0xFF1e1e1e),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide:
                  const BorderSide(color: Color(0xFF00E676), width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
