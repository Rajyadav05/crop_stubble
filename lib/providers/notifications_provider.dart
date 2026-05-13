import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/notification_model.dart';
import '../repositories/notifications_repository.dart';
import 'auth_provider.dart';

// ── Repository ───────────────────────────────────────────────────────────────

final notificationsRepositoryProvider =
    Provider<NotificationsRepository>((ref) {
  return NotificationsRepository(Supabase.instance.client);
});

// ── Notifications List ───────────────────────────────────────────────────────

final notificationsProvider =
    FutureProvider<List<NotificationModel>>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return [];

  final repo = ref.watch(notificationsRepositoryProvider);
  return repo.fetchNotifications(user['id'] as String);
});

// ── Unread Count ─────────────────────────────────────────────────────────────

final unreadNotificationCountProvider = FutureProvider<int>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return 0;

  final repo = ref.watch(notificationsRepositoryProvider);
  return repo.fetchUnreadCount(user['id'] as String);
});

// ── Realtime Stream ──────────────────────────────────────────────────────────
// Note: This provider only emits real-time events without invalidating other
// providers to prevent cascading rebuilds. Invalidation happens only in response
// to user actions (mark as read, delete) through the ActionNotifier.

final notificationRealtimeProvider = StreamProvider<NotificationModel>((ref) {
  final user = ref.watch(currentUserProvider);
  if (user == null) return const Stream.empty();

  final repo = ref.watch(notificationsRepositoryProvider);
  final controller = StreamController<NotificationModel>();

  final channel = repo.subscribeToNotifications(
    user['id'] as String,
    (payload) {
      try {
        final notification = NotificationModel.fromJson(payload);
        controller.add(notification);
        // Don't invalidate here to prevent cascading rebuilds!
        // Invalidation only happens when user takes explicit action
      } catch (_) {}
    },
  );

  ref.onDispose(() {
    channel.unsubscribe();
    controller.close();
  });

  return controller.stream;
});

// ── Action Notifier ──────────────────────────────────────────────────────────

class NotificationActionState {
  final bool isLoading;
  final String? error;
  NotificationActionState({this.isLoading = false, this.error});
}

class NotificationActionNotifier
    extends StateNotifier<NotificationActionState> {
  final NotificationsRepository _repository;
  final Ref _ref;

  NotificationActionNotifier(this._repository, this._ref)
      : super(NotificationActionState());

  Future<void> markRead(String notificationId) async {
    try {
      await _repository.markNotificationRead(notificationId);
      _ref.invalidate(notificationsProvider);
      _ref.invalidate(unreadNotificationCountProvider);
    } catch (_) {}
  }

  Future<void> markAllRead() async {
    state = NotificationActionState(isLoading: true);
    try {
      final user = _ref.read(currentUserProvider);
      if (user == null) return;
      await _repository.markAllRead(user['id'] as String);
      _ref.invalidate(notificationsProvider);
      _ref.invalidate(unreadNotificationCountProvider);
      state = NotificationActionState(isLoading: false);
    } catch (e) {
      state = NotificationActionState(isLoading: false, error: e.toString());
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      await _repository.deleteNotification(notificationId);
      _ref.invalidate(notificationsProvider);
      _ref.invalidate(unreadNotificationCountProvider);
    } catch (_) {}
  }
}

final notificationActionProvider =
    StateNotifierProvider<NotificationActionNotifier, NotificationActionState>(
        (ref) {
  final repo = ref.watch(notificationsRepositoryProvider);
  return NotificationActionNotifier(repo, ref);
});
