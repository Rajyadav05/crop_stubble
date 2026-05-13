import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_service.dart';
import '../services/farmer_service.dart';

// ── Session Keys ─────────────────────────────────────────────────────────────
const String _kUserSessionKey = 'user_session';

// ── Providers ────────────────────────────────────────────────────────────────

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(Supabase.instance.client);
});

final farmerServiceProvider = Provider<FarmerService>((ref) {
  return FarmerService(Supabase.instance.client);
});

final currentUserProvider =
    StateNotifierProvider<SessionNotifier, Map<String, dynamic>?>((ref) {
  return SessionNotifier();
});

/// Convenience provider to get only the current user's ID string.
final currentUserIdProvider = Provider<String?>((ref) {
  final user = ref.watch(currentUserProvider);
  return user?['id'] as String?;
});

// ── Session Notifier ─────────────────────────────────────────────────────────

class SessionNotifier extends StateNotifier<Map<String, dynamic>?> {
  SessionNotifier() : super(null) {
    _loadSession();
  }

  /// Load session from SharedPreferences on startup.
  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final sessionJson = prefs.getString(_kUserSessionKey);

    if (sessionJson != null) {
      state = jsonDecode(sessionJson) as Map<String, dynamic>;
      print('[AUTH_PROVIDER] Session restored from SharedPreferences');
      print('[AUTH_PROVIDER] Farmer ID: ${state?['id']}');
      print('[AUTH_PROVIDER] Farmer Username: ${state?['username']}');
    } else {
      print('[AUTH_PROVIDER] No session found in SharedPreferences');
      state = null;
    }
  }

  /// Save session to SharedPreferences.
  Future<void> saveSession(Map<String, dynamic> userData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kUserSessionKey, jsonEncode(userData));
    state = userData;

    print('[AUTH_PROVIDER] Session saved to SharedPreferences');
    print('[AUTH_PROVIDER] Farmer ID: ${userData['id']}');
    print('[AUTH_PROVIDER] Farmer Email: ${userData['email']}');
  }

  /// Clear session on logout.
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_kUserSessionKey);
    state = null;
    
    // Also sign out from Supabase to completely clear the auth session
    try {
      await Supabase.instance.client.auth.signOut();
    } catch (e) {
      print('[AUTH_PROVIDER] Error signing out from Supabase: $e');
    }

    print('[AUTH_PROVIDER] Session cleared');
  }

  bool get isLoggedIn => state != null;
}
