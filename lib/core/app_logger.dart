import 'package:flutter/foundation.dart';
import 'env_config.dart';

/// Centralized logging utility.
/// In production, this can be hooked up to Crashlytics or Sentry.
class AppLogger {
  static void d(String message, [dynamic error, StackTrace? stackTrace]) {
    if (EnvConfig.instance.isDevelopment) {
      debugPrint('🐛 [DEBUG] $message');
      if (error != null) debugPrint('Error: $error');
      if (stackTrace != null) debugPrint('Stack: $stackTrace');
    }
  }

  static void i(String message) {
    if (!EnvConfig.instance.isProduction) {
      debugPrint('ℹ️ [INFO] $message');
    }
  }

  static void w(String message, [dynamic error, StackTrace? stackTrace]) {
    debugPrint('⚠️ [WARN] $message');
    if (error != null) debugPrint('Error: $error');
    if (stackTrace != null) debugPrint('Stack: $stackTrace');
    // TODO: Send to remote logger in production
  }

  static void e(String message, [dynamic error, StackTrace? stackTrace]) {
    debugPrint('❌ [ERROR] $message');
    if (error != null) debugPrint('Error: $error');
    if (stackTrace != null) debugPrint('Stack: $stackTrace');
    // TODO: Send to Crashlytics/Sentry in production
  }

  /// For tracking user actions or screen views
  static void event(String eventName, [Map<String, dynamic>? params]) {
    if (!EnvConfig.instance.isProduction) {
      debugPrint('📊 [EVENT] $eventName - $params');
    }
    // TODO: Send to Firebase Analytics or PostHog
  }
}
