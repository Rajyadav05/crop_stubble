import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/localization/localization_helper.dart';
import '../../models/notification_model.dart';
import '../../providers/notifications_provider.dart';
import '../../widgets/notifications/notification_card_widget.dart';
import '../../widgets/notifications/notification_filter_bar.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  String _filter = 'all';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    // Activate realtime listener
    ref.watch(notificationRealtimeProvider);
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: const Color(0xFF0d0d0d),
      appBar: AppBar(
        title: Text(context.l10n.notifications),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded),
            tooltip: context.l10n.markAllRead,
            onPressed: () =>
                ref.read(notificationActionProvider.notifier).markAllRead(),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: context.l10n.settings,
            onPressed: () => context.push('/notification-settings'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _searchQuery = v.toLowerCase()),
              decoration: InputDecoration(
                hintText: context.l10n.searchNotifications,
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1a1a1a),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),
          ),

          // Filters
          NotificationFilterBar(
            selectedFilter: _filter,
            onFilterChanged: (f) => setState(() => _filter = f),
          ),
          const SizedBox(height: 8),

          // List
          Expanded(
            child: notificationsAsync.when(
              loading: () => const Center(
                  child: CircularProgressIndicator(color: Color(0xFF00E676))),
              error: (e, _) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline,
                        size: 48, color: Colors.redAccent),
                    const SizedBox(height: 12),
                    Text(context.l10n.error(e.toString()),
                        style: const TextStyle(color: Colors.redAccent)),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => ref.invalidate(notificationsProvider),
                      child: Text(context.l10n.retry,
                          style: const TextStyle(color: Color(0xFF00E676))),
                    ),
                  ],
                ),
              ),
              data: (notifications) {
                var filtered = notifications.toList();

                // Apply filter
                if (_filter == 'unread') {
                  filtered = filtered.where((n) => !n.isRead).toList();
                } else if (_filter != 'all') {
                  filtered = filtered
                      .where((n) => n.notificationType.category == _filter)
                      .toList();
                }

                // Apply search
                if (_searchQuery.isNotEmpty) {
                  filtered = filtered
                      .where((n) =>
                          n.title.toLowerCase().contains(_searchQuery) ||
                          n.message.toLowerCase().contains(_searchQuery) ||
                          (n.referenceId ?? '')
                              .toLowerCase()
                              .contains(_searchQuery))
                      .toList();
                }

                if (filtered.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _filter == 'unread'
                              ? Icons.mark_email_read_outlined
                              : Icons.notifications_off_outlined,
                          size: 64,
                          color: Colors.white24,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _filter == 'unread'
                              ? context.l10n.allCaughtUp
                              : context.l10n.noNotificationsFound,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: const Color(0xFF00E676),
                  onRefresh: () async {
                    ref.invalidate(notificationsProvider);
                    ref.invalidate(unreadNotificationCountProvider);
                  },
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final n = filtered[index];
                      return NotificationCardWidget(
                        notification: n,
                        onDismiss: () => ref
                            .read(notificationActionProvider.notifier)
                            .deleteNotification(n.id),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
