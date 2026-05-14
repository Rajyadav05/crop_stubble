import 'package:flutter/material.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/farmer_model.dart';
import '../profile_avatar.dart';
import '../notifications/notification_badge_widget.dart';

class DashboardHeader extends StatelessWidget {
  final Farmer? farmer;
  final String userName;
  final VoidCallback onProfileTap;

  const DashboardHeader({
    super.key,
    required this.farmer,
    required this.userName,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final displayName = farmer?.fullName ?? userName;
    final location = farmer?.state != null
        ? '${farmer?.district ?? ''}, ${farmer?.state}'
        : l10n.updateLocation;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                GestureDetector(
                  onTap: onProfileTap,
                  child: ProfileAvatar(
                    name: displayName,
                    imageUrl: farmer?.profileImageUrl,
                    radius: 26,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.namaste(displayName),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.location_on_rounded,
                              size: 14, color: Color(0xFF69F0AE)),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              location,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const NotificationBadgeWidget(),
        ],
      ),
    );
  }
}
