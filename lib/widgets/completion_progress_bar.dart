import 'package:flutter/material.dart';

/// Animated profile completion progress bar.
class CompletionProgressBar extends StatelessWidget {
  final int percentage;
  final bool showLabel;

  const CompletionProgressBar({
    super.key,
    required this.percentage,
    this.showLabel = true,
  });

  Color get _barColor {
    if (percentage >= 80) return const Color(0xFF00E676);
    if (percentage >= 50) return const Color(0xFFFFD740);
    return const Color(0xFFFF6E40);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Profile Completion',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '$percentage%',
                  style: TextStyle(
                    color: _barColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: percentage / 100,
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            valueColor: AlwaysStoppedAnimation<Color>(_barColor),
            minHeight: 6,
          ),
        ),
      ],
    );
  }
}
