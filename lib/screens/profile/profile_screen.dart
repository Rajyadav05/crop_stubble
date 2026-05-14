import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/farmer_profile_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/completion_progress_bar.dart';
import '../../widgets/profile_avatar.dart';
import '../../core/localization/localization_helper.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final profileAsync = ref.watch(farmerProfileProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: Text(l10n.myProfileTitle),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            onPressed: () => context.push('/edit-profile'),
          ),
        ],
      ),
      body: profileAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: Color(0xFF00E676))),
        error: (e, _) => Center(
            child: Text(l10n.error(e.toString()),
                style: const TextStyle(color: Colors.redAccent))),
        data: (farmer) {
          if (farmer == null) {
            return Center(
                child: Text(l10n.noProfileFound,
                    style: const TextStyle(color: Colors.white70)));
          }
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 12),
                ProfileAvatar(
                    name: farmer.fullName,
                    imageUrl: farmer.profileImageUrl,
                    radius: 56),
                const SizedBox(height: 16),
                Text(farmer.fullName,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold)),
                Text(farmer.email,
                    style:
                        const TextStyle(color: Colors.white54, fontSize: 14)),
                const SizedBox(height: 24),
                // Completion
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1a2a1a),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                        color: const Color(0xFF00E676).withValues(alpha: 0.2)),
                  ),
                  child: Column(children: [
                    CompletionProgressBar(
                        percentage: farmer.completionPercentage),
                    if (farmer.missingFields.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: farmer.missingFields
                            .map((f) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color:
                                        Colors.orange.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(
                                        color: Colors.orange
                                            .withValues(alpha: 0.3)),
                                  ),
                                  child: Text('+ $f',
                                      style: const TextStyle(
                                          color: Colors.orange, fontSize: 11)),
                                ))
                            .toList(),
                      ),
                    ],
                  ]),
                ),
                const SizedBox(height: 24),
                _Section(title: l10n.personalInfo, icon: Icons.person_rounded,
                    children: [
                  _Row(l10n.phone, farmer.phoneNumber ?? l10n.notSet),
                ]),
                const SizedBox(height: 16),
                _Section(
                    title: l10n.location, icon: Icons.location_on_rounded,
                    children: [
                  _Row(l10n.state, farmer.state ?? l10n.notSet),
                  _Row(l10n.district, farmer.district ?? l10n.notSet),
                  _Row(l10n.village, farmer.villageAddress ?? l10n.notSet),
                ]),
                const SizedBox(height: 16),
                _Section(title: l10n.farmDetails, icon: Icons.grass_rounded,
                    children: [
                  _Row(l10n.preferredCrops,
                      farmer.preferredCrops.isEmpty
                          ? l10n.notSet
                          : farmer.preferredCrops.join(', ')),
                  _Row(l10n.totalLand,
                      farmer.totalLandArea != null
                          ? '${farmer.totalLandArea} acres'
                          : l10n.notSet),
                ]),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/edit-profile'),
                    icon: const Icon(Icons.edit_rounded),
                    label: Text(l10n.editProfileButton),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => context.push('/language-settings'),
                    icon: const Icon(Icons.language_rounded),
                    label: Text(l10n.languageSettings),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1a2a1a),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      side: BorderSide(color: const Color(0xFF00E676).withValues(alpha: 0.3)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      await ref.read(currentUserProvider.notifier).clearSession();
                      if (context.mounted) {
                        context.go('/login');
                      }
                    },
                    icon: const Icon(Icons.logout_rounded),
                    label: Text(l10n.logout),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
                      foregroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.3)),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;
  const _Section(
      {required this.title, required this.icon, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: const Color(0xFF141414),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Row(children: [
            Icon(icon, color: const Color(0xFF00E676), size: 18),
            const SizedBox(width: 8),
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14)),
          ]),
        ),
        const Divider(color: Colors.white10, height: 1),
        ...children,
      ]),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
            flex: 2,
            child: Text(label,
                style:
                    const TextStyle(color: Colors.white38, fontSize: 13))),
        const SizedBox(width: 8),
        Expanded(
          flex: 3,
          child: Text(value,
              style: TextStyle(
                  color: value == context.l10n.notSet ? Colors.white24 : Colors.white,
                  fontSize: 13,
                  fontWeight: value == context.l10n.notSet
                      ? FontWeight.normal
                      : FontWeight.w500)),
        ),
      ]),
    );
  }
}
