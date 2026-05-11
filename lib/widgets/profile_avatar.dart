import 'package:flutter/material.dart';

/// Circular profile avatar with fallback initials and optional edit overlay.
class ProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final String name;
  final double radius;
  final bool showEditBadge;
  final VoidCallback? onTap;

  const ProfileAvatar({
    super.key,
    required this.name,
    this.imageUrl,
    this.radius = 48,
    this.showEditBadge = false,
    this.onTap,
  });

  String get _initials {
    final parts = name.trim().split(' ');
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          CircleAvatar(
            radius: radius,
            backgroundColor: const Color(0xFF1B5E20),
            backgroundImage:
                imageUrl != null && imageUrl!.isNotEmpty
                    ? NetworkImage(imageUrl!)
                    : null,
            child: imageUrl == null || imageUrl!.isEmpty
                ? Text(
                    _initials,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: radius * 0.55,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : null,
          ),
          if (showEditBadge)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFF00E676),
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF0d0d0d), width: 2),
                ),
                child: const Icon(Icons.camera_alt_rounded,
                    color: Colors.black, size: 14),
              ),
            ),
        ],
      ),
    );
  }
}
