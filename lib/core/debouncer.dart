import 'dart:async';
import 'package:flutter/foundation.dart';
import 'env_config.dart';

/// Utility to debounce fast-firing events (like search input typing).
class Debouncer {
  final Duration delay;
  Timer? _timer;

  Debouncer({Duration? delay}) 
      : delay = delay ?? EnvConfig.instance.debounceDuration;

  void call(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(delay, action);
  }

  void dispose() {
    _timer?.cancel();
  }
}
